import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/usage_period_entity.dart';

/// Tokens spent this month, for everyone: what the AI APIs counted and what the AI hosts reported.
class MonthTokensCard extends StatelessWidget {
  const MonthTokensCard({super.key, required this.usage});

  final UsagePeriodEntity usage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return MetricsBarCard(
      metrics: [
        MetricWidget(
          value: numberFormat.format(usage.monthApiTokensIn),
          label: l10n.api_tokens_in_this_month,
        ),
        MetricWidget(
          value: numberFormat.format(usage.monthApiTokensOut),
          label: l10n.api_tokens_out_this_month,
        ),
        MetricWidget(
          value: numberFormat.format(usage.monthHostTokensIn),
          label: l10n.ai_host_tokens_in_this_month,
        ),
        MetricWidget(
          value: numberFormat.format(usage.monthHostTokensOut),
          label: l10n.ai_host_tokens_out_this_month,
        ),
      ],
    );
  }
}
