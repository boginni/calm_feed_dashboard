import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/admin_dashboard_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import '../../navigation/components/card_columns_component.dart';
import '../../usage/components/usage_chart_card.dart';
import 'admin_totals_card.dart';
import 'month_tokens_card.dart';
import 'usage_settings_card.dart';
import 'users_card.dart';

/// The relay and the totals, everyone's usage, the settings for everyone and every user.
class AdminOverviewComponent extends StatelessWidget {
  const AdminOverviewComponent({
    super.key,
    required this.dashboard,
    required this.now,
    required this.onEditUser,
    required this.onEditUsageSettings,
    required this.onCopy,
  });

  final AdminDashboardEntity dashboard;

  final DateTime now;

  final ValueChanged<UserProfileEntity> onEditUser;

  final VoidCallback onEditUsageSettings;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    return CardColumnsComponent(
      left: [
        AdminTotalsCard(dashboard: dashboard, now: now),
        MonthTokensCard(usage: dashboard.usage),
        UsageChartCard(
          usage: dashboard.usage,
          title: context.l10n.last_x_days(dashboard.usage.days.length),
        ),
        UsageSettingsCard(
          settings: dashboard.usageSettings,
          onEdit: onEditUsageSettings,
        ),
        UsersCard(users: dashboard.users, onEdit: onEditUser, onCopy: onCopy),
      ],
    );
  }
}
