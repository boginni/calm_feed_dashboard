import 'daily_usage_entity.dart';
import 'source_counts_entity.dart';

/// The days a chart shows, oldest first, with a day for every date, used or not.
class UsagePeriodEntity {
  const UsagePeriodEntity({required this.days});

  final List<DailyUsageEntity> days;

  /// The days of the current month.
  Iterable<DailyUsageEntity> get thisMonth {
    final today = days.isEmpty ? DateTime.now().toUtc() : days.last.day;

    return days.where(
      (usage) => usage.day.year == today.year && usage.day.month == today.month,
    );
  }

  int get monthItems => thisMonth.fold(0, (sum, usage) => sum + usage.items);

  double get monthCostUsd =>
      thisMonth.fold(0, (sum, usage) => sum + usage.costUsd);

  int get monthApiTokensIn =>
      thisMonth.fold(0, (sum, usage) => sum + usage.tokensIn);

  int get monthApiTokensOut =>
      thisMonth.fold(0, (sum, usage) => sum + usage.tokensOut);

  int get monthHostTokensIn =>
      thisMonth.fold(0, (sum, usage) => sum + usage.hostTokensIn);

  int get monthHostTokensOut =>
      thisMonth.fold(0, (sum, usage) => sum + usage.hostTokensOut);

  SourceCountsEntity get counts => days.fold(
    const SourceCountsEntity(),
    (sum, usage) => sum + usage.counts,
  );

  int get busiestDayItems => days.fold(
    0,
    (most, usage) => usage.counts.judged + usage.counts.failed > most
        ? usage.counts.judged + usage.counts.failed
        : most,
  );
}
