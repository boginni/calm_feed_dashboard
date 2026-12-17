import 'host_entity.dart';
import 'provider_status_entity.dart';

/// The relay's health, written by the relay every minute.
class RelayStatusEntity {
  const RelayStatusEntity({
    this.version = '',
    this.heartbeat,
    this.startedAt,
    this.cacheSize = 0,
    this.providers = const [],
    this.hosts = const [],
  });

  final String version;

  final DateTime? heartbeat;

  final DateTime? startedAt;

  /// Verdicts kept in the relay's memory.
  final int cacheSize;

  final List<ProviderStatusEntity> providers;

  final List<HostEntity> hosts;

  bool isOnline(DateTime now) =>
      heartbeat != null && now.difference(heartbeat!).inMinutes < 3;
}
