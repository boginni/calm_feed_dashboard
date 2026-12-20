import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/repositories/test_data_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/map_reading_format.dart';

class TestDataRepositoryImpl implements TestDataRepository {
  const TestDataRepositoryImpl(this.firestore);

  final FirestoreDatasource firestore;

  @override
  Future<Result<void>> clearMyUsage() async {
    try {
      final userId = await firestore.currentUserId();
      final userPath = 'users/$userId';
      final usageDocuments = await firestore.queryDocuments(
        'usage',
        parentPath: userPath,
      );
      final deviceDocuments = await firestore.queryDocuments(
        'devices',
        parentPath: userPath,
      );
      final demoDeviceDocuments = deviceDocuments.where(
        (document) => MapReadingFormat(document.data).flag('demo'),
      );

      await Future.wait([
        for (final document in usageDocuments)
          firestore.deleteDocument('$userPath/usage/${document.id}'),

        for (final document in demoDeviceDocuments)
          firestore.deleteDocument('$userPath/devices/${document.id}'),
      ]);

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> clearEveryonesUsage() async {
    try {
      final statsDocuments = await firestore.queryDocuments('stats');

      await Future.wait([
        for (final document in statsDocuments)
          firestore.deleteDocument('stats/${document.id}'),
      ]);

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
