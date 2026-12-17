import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/user_dashboard_entity.dart';
import '../../navigation/components/card_columns_component.dart';
import '../../usage/components/usage_chart_card.dart';
import 'devices_card.dart';
import 'month_tokens_card.dart';
import 'month_usage_card.dart';

class DashboardSuccessComponent extends StatelessWidget {
  const DashboardSuccessComponent({
    super.key,
    required this.dashboard,
    required this.isSaving,
    required this.onForgetDevice,
  });

  final UserDashboardEntity dashboard;

  final bool isSaving;

  final ValueChanged<String> onForgetDevice;

  @override
  Widget build(BuildContext context) {
    return CardColumnsComponent(
      left: [
        MonthUsageCard(
          profile: dashboard.profile,
          usage: dashboard.usage,
          deviceCount: dashboard.devices.length,
          aiHostCount: dashboard.hosts.length,
        ),
        MonthTokensCard(usage: dashboard.usage),
        UsageChartCard(
          usage: dashboard.usage,
          title: context.l10n.last_x_days(dashboard.usage.days.length),
        ),
        DevicesCard(
          devices: dashboard.devices,
          isSaving: isSaving,
          onForget: onForgetDevice,
        ),
      ],
    );
  }
}
