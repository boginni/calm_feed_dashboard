import 'global_day_entity.dart';
import 'host_entity.dart';
import 'provider_config_entity.dart';
import 'relay_server_entity.dart';
import 'relay_status_entity.dart';
import 'usage_period_entity.dart';
import 'usage_settings_entity.dart';
import 'user_profile_entity.dart';

/// Everything the admin dashboard shows.
class AdminDashboardEntity {
  const AdminDashboardEntity({
    required this.usage,
    this.days = const [],
    this.relay,
    this.users = const [],
    this.providers = const [],
    this.hosts = const [],
    this.relays = const [],
    this.relayUrl = '',
    this.usageSettings = const UsageSettingsEntity(),
  });

  /// Everyone's usage, for the chart.
  final UsagePeriodEntity usage;

  /// The same days, with who was active.
  final List<GlobalDayEntity> days;

  /// Null until the relay has run once.
  final RelayStatusEntity? relay;

  /// Most recently seen first.
  final List<UserProfileEntity> users;

  /// The LLM APIs, in the order the relay tries them.
  final List<ProviderConfigEntity> providers;

  /// Every AI host, as set up and as the relay last saw it.
  final List<HostEntity> hosts;

  /// The AI hosts in the infrastructure (Calm Feed GPU hosts), whoever owns them.
  List<HostEntity> get infrastructureHosts =>
      hosts.where((host) => host.isShared).toList();

  /// Every relay server, the one users are pointed to first.
  final List<RelayServerEntity> relays;

  /// Where users are pointed (`config/relay`); empty until it has run.
  final String relayUrl;

  /// What every user without their own settings may use.
  final UsageSettingsEntity usageSettings;
}
