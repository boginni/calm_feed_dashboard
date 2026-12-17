import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../records/source_share_record.dart';

/// The chart's legend as a table: each source's colour, name, count and share of the total.
class SourceSharesWidget extends StatelessWidget {
  const SourceSharesWidget({super.key, required this.shares});

  final List<SourceShareRecord> shares;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final percentFormat = NumberFormat.percentPattern(locale);
    final total = shares.fold<int>(0, (sum, share) => sum + share.count);
    final figureStyle = theme.textTheme.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final shareStyle = figureStyle?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final share in shares)
          SizedBox(
            height: 32,
            child: Row(
              spacing: 12,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: share.color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: const SizedBox.square(dimension: 10),
                ),
                Expanded(
                  child: Text(share.label, overflow: TextOverflow.ellipsis),
                ),
                Text(numberFormat.format(share.count), style: figureStyle),
                SizedBox(
                  width: 44,
                  child: Text(
                    percentFormat.format(total == 0 ? 0 : share.count / total),
                    textAlign: TextAlign.end,
                    style: shareStyle,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
