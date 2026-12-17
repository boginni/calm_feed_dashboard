import 'dart:ui';

/// A colour and what it stands for, in a `ChartLegendWidget`.
class LegendItemEntity {
  const LegendItemEntity({
    required this.label,
    required this.color,
  });

  final String label;

  final Color color;
}
