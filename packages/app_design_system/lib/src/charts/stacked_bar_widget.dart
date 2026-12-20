import 'package:flutter/material.dart';

import 'stacked_bar_entity.dart';
import 'stacked_bar_segment_widget.dart';

/// One bar, its parts scaled to [maxHeight] for a total of [maxTotal].
class StackedBarWidget extends StatelessWidget {
  const StackedBarWidget({
    super.key,
    required this.bar,
    required this.colors,
    required this.maxTotal,
    required this.maxHeight,
  });

  final StackedBarEntity bar;

  final List<Color> colors;

  final num maxTotal;

  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final lastIndex = bar.values.lastIndexWhere((value) => value > 0);
    final shownIndicesTopFirst = [
      for (var i = bar.values.length - 1; i >= 0; i--) i,
    ].where((i) => bar.values[i] > 0);

    return Tooltip(
      message: bar.tooltip,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          for (final i in shownIndicesTopFirst)
            StackedBarSegmentWidget(
              height: maxTotal == 0 ? 0 : bar.values[i] / maxTotal * maxHeight,
              color: colors[i % colors.length],
              isTop: i == lastIndex,
            ),
        ],
      ),
    );
  }
}
