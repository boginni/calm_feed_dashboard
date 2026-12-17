import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/device_entity.dart';

/// Every browser signed in to Calm Feed with this account, one row each.
class DevicesCard extends StatelessWidget {
  const DevicesCard({
    super.key,
    required this.devices,
    required this.isSaving,
    required this.onForget,
  });

  final List<DeviceEntity> devices;

  final bool isSaving;

  final ValueChanged<String> onForget;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final phonePattern = RegExp('android|ios|iphone', caseSensitive: false);

    return SectionCard(
      title: l10n.devices,
      bodyPadding: EdgeInsets.zero,
      child: DenseTableWidget(
        emptyText: l10n.no_devices_yet,
        columns: [
          DataColumn(label: Text(l10n.device)),
          DataColumn(label: Text(l10n.browser)),
          DataColumn(label: Text(l10n.version)),
          DataColumn(label: Text(l10n.last_seen)),
          DataColumn(label: Text(l10n.items), numeric: true),
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final device in devices)
            DataRow(
              cells: [
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      Icon(
                        phonePattern.hasMatch(device.platform)
                            ? Icons.smartphone_outlined
                            : Icons.laptop_outlined,
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                      Text(
                        device.name.isEmpty ? l10n.unnamed_device : device.name,
                      ),
                    ],
                  ),
                ),
                DataCell(
                  Text(
                    [
                      device.browser,
                      device.platform,
                    ].where((part) => part.isNotEmpty).join(' · '),
                  ),
                ),
                DataCell(
                  Text(device.version.isEmpty ? '–' : 'v${device.version}'),
                ),
                DataCell(Text(_lastSeenText(device.lastSeen, dateFormat))),
                DataCell(Text(numberFormat.format(device.items))),
                DataCell(
                  IconButton(
                    tooltip: l10n.forget_this_device,
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: isSaving ? null : () => onForget(device.id),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _lastSeenText(DateTime? lastSeen, DateFormat dateFormat) {
    return lastSeen == null ? '–' : dateFormat.format(lastSeen);
  }
}
