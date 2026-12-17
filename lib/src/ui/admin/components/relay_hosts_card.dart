import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';

/// The AI hosts admins put in the infrastructure (Calm Feed GPU hosts), one row each: switch it, edit it, remove it.
class RelayHostsCard extends StatelessWidget {
  const RelayHostsCard({
    super.key,
    required this.hosts,
    required this.users,
    required this.relays,
    required this.onEdit,
    required this.onRemove,
    required this.onEnabledChanged,
    required this.onCopy,
  });

  final List<HostEntity> hosts;

  /// To show each owner's email.
  final List<UserProfileEntity> users;

  /// To show each AI host's relay by name.
  final List<RelayServerEntity> relays;

  final ValueChanged<HostEntity> onEdit;

  final ValueChanged<HostEntity> onRemove;

  final void Function(HostEntity host, bool isEnabled) onEnabledChanged;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final emailsById = {
      for (final user in users)
        user.id: user.email.isEmpty ? user.id : user.email,
    };

    final relayNamesById = {
      for (final relay in relays)
        relay.id: relay.name.isEmpty ? relay.id : relay.name,
    };

    final onlineCount = hosts.where((host) => host.isOnline).length;

    return SectionCard(
      title: l10n.ai_hosts_in_the_infrastructure,
      subtitle: l10n.x_of_y_online(onlineCount, hosts.length),
      bodyPadding: EdgeInsets.zero,
      child: DenseTableWidget(
        emptyText: l10n.no_ai_host_is_in_the_infrastructure_yet,
        columns: [
          DataColumn(label: Text(l10n.status)),
          DataColumn(label: Text(l10n.name)),
          DataColumn(label: Text(l10n.id)),
          DataColumn(label: Text(l10n.owner)),
          DataColumn(label: Text(l10n.relay)),
          DataColumn(label: Text(l10n.model)),
          DataColumn(label: Text(l10n.today), numeric: true),
          DataColumn(label: Text(l10n.in_use)),
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final host in hosts)
            DataRow(
              onSelectChanged: (isSelected) => onEdit(host),
              cells: [
                DataCell(
                  Tooltip(
                    message: host.lastSeen == null
                        ? l10n.never_connected
                        : l10n.last_seen_x(dateFormat.format(host.lastSeen!)),
                    child: StatusDotWidget(
                      label: host.isOnline ? l10n.online : l10n.offline,
                      color: host.isOnline ? scheme.primary : scheme.outline,
                    ),
                  ),
                ),
                DataCell(Text(host.name.isEmpty ? host.id : host.name)),
                DataCell(
                  CopyableTextWidget(
                    text: host.id,
                    copyTooltip: l10n.copy,
                    onCopy: () => onCopy(host.id),
                  ),
                ),
                DataCell(
                  Text(emailsById[host.ownerId] ?? l10n.nobody),
                ),
                DataCell(
                  Text(relayNamesById[host.relayId] ?? l10n.default_relay),
                ),
                DataCell(Text(_modelText(host, l10n))),
                DataCell(Text(numberFormat.format(host.answeredToday))),
                DataCell(
                  Switch(
                    value: host.isEnabled,
                    onChanged: (isEnabled) => onEnabledChanged(host, isEnabled),
                  ),
                ),
                DataCell(
                  RowActionsWidget(
                    editTooltip: l10n.edit,
                    removeTooltip: l10n.remove,
                    onEdit: () => onEdit(host),
                    onRemove: () => onRemove(host),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _modelText(HostEntity host, AppLocalizations l10n) {
    if (host.model.isEmpty) {
      return '–';
    }

    final isWaitingForModel = host.isOnline && host.isModelLoaded == false;

    if (isWaitingForModel) {
      return '${host.model} · ${l10n.model_not_loaded}';
    }

    return host.model;
  }
}
