import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/usage_period_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';

/// This month's AI checks against the monthly limit, with the devices and AI hosts counted beside them.
class MonthUsageCard extends StatelessWidget {
  const MonthUsageCard({
    super.key,
    required this.profile,
    required this.usage,
    required this.deviceCount,
    required this.aiHostCount,
  });

  final UserProfileEntity profile;

  final UsagePeriodEntity usage;

  final int deviceCount;

  final int aiHostCount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final limit = profile.monthlyLimit;
    final items = usage.monthItems;
    final hasLimit = limit != null && limit > 0;
    final usedShare = hasLimit ? items / limit : 0.0;
    final isLimitReached = usedShare >= 1;
    final leftThisMonth = hasLimit ? (limit - items).clamp(0, limit) : null;

    return MetricsBarCard(
      metrics: [
        MetricWidget(
          value: numberFormat.format(items),
          label: l10n.checked_by_the_ai,
          valueColor: theme.colorScheme.primary,
        ),
        MetricWidget(
          value: hasLimit ? numberFormat.format(limit) : '–',
          label: hasLimit ? l10n.monthly_limit : l10n.no_limit,
        ),
        MetricWidget(
          value: leftThisMonth == null
              ? '–'
              : numberFormat.format(leftThisMonth),
          label: l10n.left_this_month,
          valueColor: isLimitReached ? theme.colorScheme.error : null,
        ),
        MetricWidget(
          value: numberFormat.format(deviceCount),
          label: l10n.devices,
        ),
        MetricWidget(
          value: numberFormat.format(aiHostCount),
          label: l10n.ai_hosts,
        ),
      ],
      footer: hasLimit
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                LinearProgressIndicator(
                  value: usedShare.clamp(0, 1),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  color: isLimitReached ? theme.colorScheme.error : null,
                ),
                if (isLimitReached)
                  Text(
                    l10n.limit_reached_keywords_until_next_month,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
              ],
            )
          : null,
    );
  }
}
