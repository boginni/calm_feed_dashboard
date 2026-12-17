import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/usage_period_entity.dart';
import '../records/source_share_record.dart';
import '../usage_colors.dart';
import 'source_shares_widget.dart';

/// Items judged each day, stacked by where the verdict came from, beside each source's share of the period.
class UsageChartCard extends StatelessWidget {
  const UsageChartCard({
    super.key,
    required this.usage,
    required this.title,
    this.sideBySideWidth = 760,
  });

  final UsagePeriodEntity usage;

  final String title;

  /// From this width the breakdown sits beside the chart; under it, below.
  final double sideBySideWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = UsageColors.fromScheme(Theme.of(context).colorScheme);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dayFormat = DateFormat.MMMd(locale);
    final numberFormat = NumberFormat.decimalPattern(locale);
    final counts = usage.counts;
    final days = usage.days;
    final chart = StackedBarChartWidget(
      colors: colors.stack,
      startLabel: days.isEmpty ? '' : dayFormat.format(days.first.day),
      endLabel: days.isEmpty ? '' : dayFormat.format(days.last.day),
      bars: [
        for (final day in days)
          StackedBarEntity(
            values: [
              day.counts.cache,
              day.counts.host,
              day.counts.free,
              day.counts.paid,
              day.counts.failed,
            ],
            tooltip: l10n.x_y_items(
              dayFormat.format(day.day),
              numberFormat.format(day.counts.judged + day.counts.failed),
            ),
          ),
      ],
    );
    final shares = SourceSharesWidget(
      shares: [
        SourceShareRecord(
          label: l10n.already_judged,
          color: colors.cache,
          count: counts.cache,
        ),
        SourceShareRecord(
          label: l10n.an_ai_host,
          color: colors.host,
          count: counts.host,
        ),
        SourceShareRecord(
          label: l10n.free_apis,
          color: colors.free,
          count: counts.free,
        ),
        SourceShareRecord(
          label: l10n.paid_api,
          color: colors.paid,
          count: counts.paid,
        ),
        SourceShareRecord(
          label: l10n.keywords_only,
          color: colors.failed,
          count: counts.failed,
        ),
      ],
    );

    return SectionCard(
      title: title,
      trailing: Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: Text(
          l10n.x_items(numberFormat.format(counts.judged + counts.failed)),
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSideBySide = constraints.maxWidth >= sideBySideWidth;

          if (isSideBySide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 32,
              children: [
                Expanded(flex: 3, child: chart),
                Expanded(flex: 2, child: shares),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [chart, shares],
          );
        },
      ),
    );
  }
}
