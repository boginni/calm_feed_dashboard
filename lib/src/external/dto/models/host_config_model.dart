import '../../../domain/dto/params/host_params_entity.dart';

/// What admins write to `hosts/{id}`; the relay adds online, model, lastSeen...
class HostConfigModel {
  const HostConfigModel(this.params);

  final HostParamsEntity params;

  Map<String, Object?> toFields() {
    return {
      'name': params.name,
      'owner': params.ownerId,
      'shared': params.isShared,
      'enabled': params.isEnabled,
      'relayId': params.relayId,
    };
  }
}
