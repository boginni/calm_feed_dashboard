import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/global_usage_entity.dart';

/// Today and this month, for everyone together.
class EveryoneTotalsCard extends StatelessWidget {
  const EveryoneTotalsCard({super.key, required this.usage});

  final GlobalUsageEntity usage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final percentFormat = NumberFormat.percentPattern(locale);
    final latest = usage.days.isEmpty ? null : usage.days.last;
    final counts = usage.usage.counts;
    final checked = counts.judged + counts.failed;

    return MetricsBarCard(
      metrics: [
        MetricWidget(
          value: numberFormat.format(latest?.activeUsers ?? 0),
          label: l10n.people_on_the_last_day,
        ),
        MetricWidget(
          value: numberFormat.format(latest?.activeDevices ?? 0),
          label: l10n.devices_on_the_last_day,
        ),
        MetricWidget(
          value: numberFormat.format(usage.usage.monthItems),
          label: l10n.posts_checked_this_month,
        ),
        MetricWidget(
          value: checked == 0
              ? '–'
              : percentFormat.format(counts.cache / checked),
          label: l10n.answered_from_memory,
        ),
      ],
    );
  }
}
