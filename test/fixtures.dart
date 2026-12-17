import 'package:calm_feed_dashboard/src/domain/dto/entities/admin_dashboard_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/audit_source_enum.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/daily_usage_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/device_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/global_day_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/host_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_config_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_status_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/relay_server_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/relay_status_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/source_counts_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/usage_period_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/user_dashboard_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/user_profile_entity.dart';

final today = DateTime.utc(2026, 12, 15);

final usage = UsagePeriodEntity(
  days: [
    for (var i = 29; i >= 0; i--)
      DailyUsageEntity(
        day: today.subtract(Duration(days: i)),
        counts: SourceCountsEntity(
          cache: 300 + (i * 37) % 200,
          host: i % 6 == 0 ? 0 : 1200 + (i * 91) % 900,
          free: i % 6 == 0 ? 900 : (i * 53) % 300,
          paid: i % 6 == 0 ? 400 : 0,
          failed: i % 9 == 0 ? 120 : 10,
        ),
        costUsd: i % 6 == 0 ? 0.03 : 0,
      ),
  ],
);

final lastSeen = DateTime.utc(2026, 12, 15, 14, 30);

final profile = UserProfileEntity(
  id: 'alice',
  email: 'alice@example.com',
  allowedSources: const [AuditSourceEnum.host, AuditSourceEnum.free],
  chosenSources: const [AuditSourceEnum.host],
  monthlyLimit: 150000,
  lastSeen: lastSeen,
);

final userDashboard = UserDashboardEntity(
  profile: profile,
  usage: usage,
  isAdmin: true,
  devices: [
    DeviceEntity(
      id: 'chrome',
      name: 'Chrome on Linux',
      browser: 'Chrome',
      platform: 'Linux',
      version: '0.6.0',
      lastSeen: lastSeen,
      items: 41200,
    ),
    DeviceEntity(
      id: 'phone',
      name: 'Firefox on Android',
      browser: 'Firefox',
      platform: 'Android',
      version: '0.6.0',
      lastSeen: lastSeen.subtract(const Duration(hours: 3)),
      items: 8300,
    ),
  ],
  hosts: [
    HostEntity(
      id: 'alice-pc',
      name: "Alice's PC",
      isOnline: true,
      model: 'qwen3:4b',
      isModelLoaded: true,
      lastSeen: lastSeen,
      answeredToday: 1840,
    ),
  ],
);

const groqStatus = ProviderStatusEntity(
  name: 'groq-free',
  isFree: true,
  model: 'qwen/qwen3-32b',
  requestsToday: 412,
  leftToday: 488,
  isConfigured: true,
);

const deepinfraStatus = ProviderStatusEntity(
  name: 'deepinfra',
  model: 'Qwen/Qwen3-32B',
  requestsToday: 37,
  failedToday: 2,
  isConfigured: true,
  isCoolingDown: true,
  lastError: 'HTTP 429: rate limited',
);

final adminDashboard = AdminDashboardEntity(
  usage: usage,
  days: [
    for (final day in usage.days)
      GlobalDayEntity(usage: day, activeUsers: 7, activeDevices: 12),
  ],
  relay: RelayStatusEntity(
    version: '0.1.0',
    heartbeat: lastSeen,
    startedAt: lastSeen.subtract(const Duration(days: 2)),
    cacheSize: 48210,
    providers: const [groqStatus, deepinfraStatus],
    hosts: userDashboard.hosts,
  ),
  relays: [
    const RelayServerEntity(
      id: 'home-pc',
      name: 'Home PC',
      url: 'https://relay.example.com',
      isPointedTo: true,
    ),
    const RelayServerEntity(
      id: 'vps',
      name: 'VPS',
      url: 'https://vps.example.com',
    ),
  ],
  providers: const [
    ProviderConfigEntity(
      id: 'groq-free',
      isFree: true,
      baseUrl: 'https://api.groq.com/openai/v1',
      model: 'qwen/qwen3-32b',
      dailyRequests: 900,
      hasKey: true,
      status: groqStatus,
    ),
    ProviderConfigEntity(
      id: 'openrouter-free',
      isFree: true,
      baseUrl: 'https://openrouter.ai/api/v1',
      model: 'qwen/qwen3-32b:free',
      dailyRequests: 45,
      isEnabled: false,
      order: 1,
    ),
    ProviderConfigEntity(
      id: 'deepinfra',
      baseUrl: 'https://api.deepinfra.com/v1/openai',
      model: 'Qwen/Qwen3-32B',
      priceInPerMillion: 0.08,
      priceOutPerMillion: 0.28,
      hasKey: true,
      order: 2,
      status: deepinfraStatus,
    ),
  ],
  hosts: userDashboard.hosts,
  relayUrl: 'https://relay.example.com',
  users: [
    profile,
    UserProfileEntity(
      id: 'bob',
      email: 'bob@example.com',
      allowedSources: const [AuditSourceEnum.free, AuditSourceEnum.paid],
      monthlyLimit: 5000,
      hasCustomUsage: true,
      lastSeen: lastSeen.subtract(const Duration(days: 1)),
    ),
  ],
);
