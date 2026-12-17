import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import 'provider_status_widget.dart';

/// The LLM APIs the relay uses, in the order it tries them, one row each: switch it, edit it, remove it.
class ProvidersCard extends StatelessWidget {
  const ProvidersCard({
    super.key,
    required this.providers,
    required this.relays,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
    required this.onEnabledChanged,
    required this.onCopy,
  });

  final List<ProviderConfigEntity> providers;

  /// To show each API's relay by name.
  final List<RelayServerEntity> relays;

  final VoidCallback onAdd;

  final ValueChanged<ProviderConfigEntity> onEdit;

  final ValueChanged<ProviderConfigEntity> onRemove;

  final void Function(ProviderConfigEntity provider, bool isEnabled)
  onEnabledChanged;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final relayNamesById = {
      for (final relay in relays)
        relay.id: relay.name.isEmpty ? relay.id : relay.name,
    };

    return SectionCard(
      title: l10n.ai_apis,
      subtitle: l10n.today_as_the_relay_last_reported,
      bodyPadding: EdgeInsets.zero,
      trailing: FilledButton.tonalIcon(
        onPressed: onAdd,
        icon: const Icon(Icons.add),
        label: Text(l10n.add_api),
      ),
      child: DenseTableWidget(
        emptyText: l10n.no_apis_yet,
        columns: [
          DataColumn(label: Text(l10n.status)),
          DataColumn(label: Text(l10n.id)),
          DataColumn(label: Text(l10n.tier)),
          DataColumn(label: Text(l10n.model)),
          DataColumn(label: Text(l10n.relay)),
          DataColumn(label: Text(l10n.requests), numeric: true),
          DataColumn(label: Text(l10n.left), numeric: true),
          DataColumn(label: Text(l10n.failed), numeric: true),
          DataColumn(label: Text(l10n.in_use)),
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final provider in providers)
            DataRow(
              onSelectChanged: (isSelected) => onEdit(provider),
              cells: [
                DataCell(ProviderStatusWidget(provider: provider)),
                DataCell(
                  CopyableTextWidget(
                    text: provider.id,
                    copyTooltip: l10n.copy,
                    onCopy: () => onCopy(provider.id),
                  ),
                ),
                DataCell(Text(provider.isFree ? l10n.free : l10n.paid)),
                DataCell(
                  provider.isTest
                      ? Text(l10n.test_provider)
                      : CopyableTextWidget(
                          text: provider.model,
                          copyTooltip: l10n.copy,
                          onCopy: () => onCopy(provider.model),
                        ),
                ),
                DataCell(
                  Text(relayNamesById[provider.relayId] ?? l10n.every_relay),
                ),
                DataCell(
                  Text(
                    _countText(provider.status?.requestsToday, numberFormat),
                  ),
                ),
                DataCell(
                  Text(_countText(provider.status?.leftToday, numberFormat)),
                ),
                DataCell(
                  Text(_countText(provider.status?.failedToday, numberFormat)),
                ),
                DataCell(
                  Switch(
                    value: provider.isEnabled,
                    onChanged: (isEnabled) =>
                        onEnabledChanged(provider, isEnabled),
                  ),
                ),
                DataCell(
                  RowActionsWidget(
                    editTooltip: l10n.edit,
                    removeTooltip: l10n.remove,
                    onEdit: () => onEdit(provider),
                    onRemove: () => onRemove(provider),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _countText(int? count, NumberFormat numberFormat) {
    return count == null ? '–' : numberFormat.format(count);
  }
}
