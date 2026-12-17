import '../../../domain/dto/entities/daily_usage_entity.dart';
import '../../../domain/dto/entities/global_day_entity.dart';
import '../../../domain/dto/entities/source_counts_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';

/// `users/{uid}/usage/{YYYY-MM-DD}` and `stats/{YYYY-MM-DD}`, written by the relay.
class DailyUsageModel {
  const DailyUsageModel(this.document);

  final FirestoreDocumentModel document;

  DailyUsageEntity toEntity() {
    final fields = MapReadingFormat(document.data);

    return DailyUsageEntity(
      day: DateTime.tryParse('${document.id}T00:00:00Z') ?? DateTime.utc(1970),
      counts: SourceCountsEntity(
        cache: fields.integer('cache'),
        host: fields.integer('host'),
        free: fields.integer('free'),
        paid: fields.integer('paid'),
        failed: fields.integer('failed'),
      ),
      tokensIn: fields.integer('tokensIn'),
      tokensOut: fields.integer('tokensOut'),
      costUsd: fields.decimal('costUsd'),
      hostTokensIn: fields.integer('hostTokensIn'),
      hostTokensOut: fields.integer('hostTokensOut'),
      itemsByDevice: fields.integers('devices'),
      itemsBySite: fields.integers('sites'),
    );
  }

  GlobalDayEntity toGlobalEntity() {
    final fields = MapReadingFormat(document.data);

    return GlobalDayEntity(
      usage: toEntity(),
      activeUsers: fields.integer('activeUsers'),
      activeDevices: fields.integer('activeDevices'),
      requests: fields.integer('requests'),
      itemsByProvider: fields.integers('providers'),
    );
  }

  /// One entry for each of the `count` days up to `today`, an empty day where nothing was counted.
  static List<DailyUsageEntity> fillDays(
    List<DailyUsageEntity> counted, {
    required DateTime today,
    required int count,
  }) {
    final byDay = {for (final usage in counted) _dayKey(usage.day): usage};
    final lastDay = DateTime.utc(today.year, today.month, today.day);

    return [
      for (var i = count - 1; i >= 0; i--)
        byDay[_dayKey(lastDay.subtract(Duration(days: i)))] ??
            DailyUsageEntity(day: lastDay.subtract(Duration(days: i))),
    ];
  }

  static String _dayKey(DateTime day) => day.toIso8601String().substring(0, 10);
}
