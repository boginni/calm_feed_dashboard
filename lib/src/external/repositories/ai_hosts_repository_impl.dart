import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/own_ai_hosts_entity.dart';
import '../../domain/repositories/ai_hosts_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/host_model.dart';
import '../dto/models/map_reading_format.dart';

class AiHostsRepositoryImpl implements AiHostsRepository {
  const AiHostsRepositoryImpl(this.firestore);

  final FirestoreDatasource firestore;

  @override
  Future<Result<OwnAiHostsEntity>> loadOwnAiHosts() async {
    try {
      final userId = await firestore.currentUserId();
      final claims = await firestore.tokenClaims();
      final hostDocuments = await firestore.queryDocuments(
        'hosts',
        equalField: 'owner',
        equalValue: userId,
      );

      return Result.success(
        OwnAiHostsEntity(
          hosts: [
            for (final document in hostDocuments)
              HostModel(
                document.id,
                MapReadingFormat(document.data),
              ).toEntity(),
          ],
          isAdmin: claims['admin'] == true,
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> setInInfrastructure(
    String hostId, {
    required bool isInInfrastructure,
  }) async {
    try {
      await firestore.updateFields('hosts/$hostId', {
        'shared': isInInfrastructure,
      });

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
