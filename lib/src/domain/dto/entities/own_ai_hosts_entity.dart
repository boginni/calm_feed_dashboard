import 'host_entity.dart';

/// The signed-in user's own AI hosts, registered from the extension.
class OwnAiHostsEntity {
  const OwnAiHostsEntity({required this.hosts, required this.isAdmin});

  final List<HostEntity> hosts;

  /// Admins may put their own AI hosts in the infrastructure.
  final bool isAdmin;
}
