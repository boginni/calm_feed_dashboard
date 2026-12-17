import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import 'relay_pointing_widget.dart';

/// Every relay server, one row each, and which one every extension is sent to.
class RelayServersCard extends StatelessWidget {
  const RelayServersCard({
    super.key,
    required this.relays,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
    required this.onPointUsers,
    required this.onCopy,
  });

  final List<RelayServerEntity> relays;

  final VoidCallback onAdd;

  final ValueChanged<RelayServerEntity> onEdit;

  final ValueChanged<RelayServerEntity> onRemove;

  final ValueChanged<RelayServerEntity> onPointUsers;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return SectionCard(
      title: l10n.relay_servers,
      subtitle: l10n.x_relay_servers(relays.length),
      bodyPadding: EdgeInsets.zero,
      trailing: FilledButton.tonalIcon(
        onPressed: onAdd,
        icon: const Icon(Icons.add),
        label: Text(l10n.add_relay_server),
      ),
      child: DenseTableWidget(
        emptyText: l10n.no_relay_servers_yet,
        columns: [
          DataColumn(label: Text(l10n.name)),
          DataColumn(label: Text(l10n.id)),
          DataColumn(label: Text(l10n.relay_address)),
          DataColumn(label: Text(l10n.users)),
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final relay in relays)
            DataRow(
              onSelectChanged: (isSelected) => onEdit(relay),
              cells: [
                DataCell(Text(relay.name.isEmpty ? relay.id : relay.name)),
                DataCell(
                  CopyableTextWidget(
                    text: relay.id,
                    copyTooltip: l10n.copy,
                    onCopy: () => onCopy(relay.id),
                  ),
                ),
                DataCell(
                  relay.url.isEmpty
                      ? Text(
                          l10n.no_address_yet,
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        )
                      : CopyableTextWidget(
                          text: relay.url,
                          copyTooltip: l10n.copy,
                          onCopy: () => onCopy(relay.url),
                        ),
                ),
                DataCell(
                  RelayPointingWidget(
                    relay: relay,
                    onPointUsers: () => onPointUsers(relay),
                  ),
                ),
                DataCell(
                  RowActionsWidget(
                    editTooltip: l10n.edit,
                    removeTooltip: l10n.remove,
                    onEdit: () => onEdit(relay),
                    onRemove: () => onRemove(relay),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
