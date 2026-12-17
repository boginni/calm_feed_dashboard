/// One bar of a `StackedBarChartWidget`: its parts from the bottom up, and what its tooltip says.
class StackedBarEntity {
  const StackedBarEntity({
    required this.values,
    this.tooltip = '',
  });

  final List<num> values;

  final String tooltip;

  num get total => values.fold<num>(0, (sum, value) => sum + value);
}
