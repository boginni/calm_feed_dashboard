import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/global_usage_entity.dart';
import '../../domain/dto/entities/usage_period_entity.dart';
import '../../domain/repositories/global_usage_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/daily_usage_model.dart';

class GlobalUsageRepositoryImpl implements GlobalUsageRepository {
  const GlobalUsageRepositoryImpl(this.firestore, {this.usageDays = 30});

  final FirestoreDatasource firestore;

  final int usageDays;

  @override
  Future<Result<GlobalUsageEntity>> loadGlobalUsage() async {
    try {
      final statsDocuments = await firestore.queryDocuments(
        'stats',
        orderBy: 'day',
        isDescending: true,
        limit: usageDays,
      );
      final days = [
        for (final document in statsDocuments.reversed)
          DailyUsageModel(document).toGlobalEntity(),
      ];

      return Result.success(
        GlobalUsageEntity(
          usage: UsagePeriodEntity(
            days: DailyUsageModel.fillDays(
              [for (final day in days) day.usage],
              today: DateTime.now().toUtc(),
              count: usageDays,
            ),
          ),
          days: days,
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
