import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/host_entity.dart';

/// The user's own AI hosts, registered from the extension, one row each, with how to add one. Admins can put
/// each in the infrastructure; everyone else sees whether it is.
class OwnAiHostsCard extends StatelessWidget {
  const OwnAiHostsCard({
    super.key,
    required this.hosts,
    required this.canChangeInfrastructure,
    required this.onInInfrastructureChanged,
  });

  final List<HostEntity> hosts;

  final bool canChangeInfrastructure;

  final void Function(HostEntity host, bool isInInfrastructure)
  onInInfrastructureChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();
    final numberFormat = NumberFormat.decimalPattern(locale);

    return SectionCard(
      title: l10n.your_ai_hosts,
      subtitle: l10n.register_an_ai_host_from_the_extension_settings,
      bodyPadding: EdgeInsets.zero,
      child: DenseTableWidget(
        emptyText: l10n.no_ai_hosts_yet,
        columns: [
          DataColumn(label: Text(l10n.name)),
          DataColumn(label: Text(l10n.status)),
          DataColumn(label: Text(l10n.model)),
          DataColumn(label: Text(l10n.last_seen)),
          DataColumn(label: Text(l10n.today), numeric: true),
          DataColumn(label: Text(l10n.in_the_infrastructure)),
        ],
        rows: [
          for (final host in hosts)
            DataRow(
              cells: [
                DataCell(Text(host.name.isEmpty ? host.id : host.name)),
                DataCell(
                  StatusDotWidget(
                    label: host.isOnline ? l10n.online : l10n.offline,
                    color: host.isOnline ? scheme.primary : scheme.outline,
                  ),
                ),
                DataCell(Text(host.model.isEmpty ? '–' : host.model)),
                DataCell(
                  Text(
                    host.lastSeen == null
                        ? l10n.never_connected
                        : dateFormat.format(host.lastSeen!),
                  ),
                ),
                DataCell(Text(numberFormat.format(host.answeredToday))),
                DataCell(
                  canChangeInfrastructure
                      ? Switch(
                          value: host.isShared,
                          onChanged: (isInInfrastructure) =>
                              onInInfrastructureChanged(
                                host,
                                isInInfrastructure,
                              ),
                        )
                      : Text(host.isShared ? l10n.yes_answer : l10n.no_answer),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
