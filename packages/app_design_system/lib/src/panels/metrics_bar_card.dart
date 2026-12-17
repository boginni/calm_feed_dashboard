import 'package:flutter/material.dart';

import 'metric_widget.dart';

/// Metrics side by side in one outlined strip, sharing its width; two to a row on narrow windows.
class MetricsBarCard extends StatelessWidget {
  const MetricsBarCard({
    super.key,
    required this.metrics,
    this.footer,
    this.narrowWidth = 640,
  });

  final List<MetricWidget> metrics;

  /// Under the metrics, across the strip, such as a progress bar.
  final Widget? footer;

  /// Below this width the metrics go two to a row.
  final double narrowWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final footer = this.footer;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < narrowWidth;
                final metricsPerRow = isNarrow ? 2 : metrics.length;

                return Wrap(
                  runSpacing: 16,
                  children: [
                    for (final metric in metrics)
                      SizedBox(
                        width: constraints.maxWidth / metricsPerRow,
                        child: metric,
                      ),
                  ],
                );
              },
            ),
            ?footer,
          ],
        ),
      ),
    );
  }
}
