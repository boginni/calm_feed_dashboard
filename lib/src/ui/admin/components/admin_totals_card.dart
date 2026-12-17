import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/admin_dashboard_entity.dart';

/// Whether the relay runs, today's activity and this month's spending, for everyone, in one strip.
class AdminTotalsCard extends StatelessWidget {
  const AdminTotalsCard({
    super.key,
    required this.dashboard,
    required this.now,
  });

  final AdminDashboardEntity dashboard;

  /// To tell whether the relay's heartbeat is recent.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final costFormat = NumberFormat.simpleCurrency(locale: locale, name: 'USD');
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();
    final today = dashboard.days.isEmpty ? null : dashboard.days.last;
    final usage = dashboard.usage;
    final relay = dashboard.relay;
    final isRelayOnline = relay != null && relay.isOnline(now);
    final heartbeat = relay?.heartbeat;
    final startedAt = relay?.startedAt;
    final relayDetails = relay == null
        ? l10n.the_relay_has_not_reported_yet
        : [
            if (relay.version.isNotEmpty) 'v${relay.version}',
            if (heartbeat != null)
              l10n.last_seen_x(dateFormat.format(heartbeat)),
            if (startedAt != null) l10n.started_x(dateFormat.format(startedAt)),
            l10n.x_verdicts_in_memory(numberFormat.format(relay.cacheSize)),
          ].join(' · ');

    return MetricsBarCard(
      metrics: [
        MetricWidget(
          value: isRelayOnline ? l10n.online : l10n.offline,
          label: l10n.relay,
          valueColor: isRelayOnline ? scheme.primary : scheme.error,
        ),
        MetricWidget(
          value: numberFormat.format(today?.activeUsers ?? 0),
          label: l10n.active_users_today,
        ),
        MetricWidget(
          value: numberFormat.format(today?.activeDevices ?? 0),
          label: l10n.active_devices_today,
        ),
        MetricWidget(
          value: numberFormat.format(usage.monthItems),
          label: l10n.items_this_month,
        ),
        MetricWidget(
          value: costFormat.format(usage.monthCostUsd),
          label: l10n.api_cost_this_month,
        ),
        MetricWidget(
          value: numberFormat.format(dashboard.users.length),
          label: l10n.users,
        ),
      ],
      footer: Text(
        relayDetails,
        style: theme.textTheme.bodySmall?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
