import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/own_ai_hosts_entity.dart';

abstract interface class AiHostsRepository {
  Future<Result<OwnAiHostsEntity>> loadOwnAiHosts();

  /// Admins only: makes their AI host a Calm Feed GPU host, or takes it out.
  Future<Result<void>> setInInfrastructure(
    String hostId, {
    required bool isInInfrastructure,
  });
}
