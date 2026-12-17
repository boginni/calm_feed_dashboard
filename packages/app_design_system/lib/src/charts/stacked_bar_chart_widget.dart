import 'package:flutter/material.dart';

import 'stacked_bar_entity.dart';
import 'stacked_bar_widget.dart';

/// Bars side by side, each made of coloured parts stacked from the bottom, scaled to the tallest bar.
class StackedBarChartWidget extends StatelessWidget {
  const StackedBarChartWidget({
    super.key,
    required this.bars,
    required this.colors,
    this.height = 160,
    this.gap = 3,
    this.startLabel = '',
    this.endLabel = '',
  });

  final List<StackedBarEntity> bars;

  /// The colour of each part, in the order of [StackedBarEntity.values].
  final List<Color> colors;

  final double height;

  final double gap;

  /// Written under the first bar, such as its date.
  final String startLabel;

  /// Written under the last bar.
  final String endLabel;

  @override
  Widget build(BuildContext context) {
    final maxTotal = bars.fold<num>(
      0,
      (most, bar) => bar.total > most ? bar.total : most,
    );
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.labelSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: height,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final bar in bars)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: gap / 2),
                        child: StackedBarWidget(
                          bar: bar,
                          colors: colors,
                          maxTotal: maxTotal,
                          maxHeight: constraints.maxHeight,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(startLabel, style: labelStyle),
            Text(endLabel, style: labelStyle),
          ],
        ),
      ],
    );
  }
}
