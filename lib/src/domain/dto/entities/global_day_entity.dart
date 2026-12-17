import 'daily_usage_entity.dart';

/// One day of everyone's usage.
class GlobalDayEntity {
  const GlobalDayEntity({
    required this.usage,
    this.activeUsers = 0,
    this.activeDevices = 0,
    this.requests = 0,
    this.itemsByProvider = const {},
  });

  final DailyUsageEntity usage;

  final int activeUsers;

  final int activeDevices;

  final int requests;

  final Map<String, int> itemsByProvider;
}
