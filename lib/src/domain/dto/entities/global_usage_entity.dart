import 'global_day_entity.dart';
import 'usage_period_entity.dart';

/// Everyone's usage, in totals no one can be picked out of: what every signed-in user sees.
class GlobalUsageEntity {
  const GlobalUsageEntity({required this.usage, this.days = const []});

  /// For the chart: a day for every date.
  final UsagePeriodEntity usage;

  /// The days counted, oldest first, with who was active.
  final List<GlobalDayEntity> days;
}
