import 'device_entity.dart';
import 'host_entity.dart';
import 'usage_period_entity.dart';
import 'user_profile_entity.dart';

/// Everything the user's dashboard shows.
class UserDashboardEntity {
  const UserDashboardEntity({
    required this.profile,
    required this.usage,
    this.devices = const [],
    this.hosts = const [],
    this.isAdmin = false,
  });

  final UserProfileEntity profile;

  final UsagePeriodEntity usage;

  /// Most recently seen first.
  final List<DeviceEntity> devices;

  /// The user's own PCs lending their GPU.
  final List<HostEntity> hosts;

  final bool isAdmin;
}
