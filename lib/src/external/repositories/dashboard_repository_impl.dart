import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/usage_period_entity.dart';
import '../../domain/dto/entities/user_dashboard_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/daily_usage_model.dart';
import '../dto/models/device_model.dart';
import '../dto/models/host_model.dart';
import '../dto/models/map_reading_format.dart';
import '../dto/models/usage_settings_model.dart';
import '../dto/models/user_profile_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this.firestore, {this.usageDays = 30});

  final FirestoreDatasource firestore;

  final int usageDays;

  @override
  Future<Result<UserDashboardEntity?>> loadDashboard() async {
    try {
      final userId = await firestore.currentUserId();
      final profileDocument = await firestore.getDocument('users/$userId');
      final claims = await firestore.tokenClaims();

      if (profileDocument == null) {
        return const Result.success(null);
      }

      final usageDocuments = await firestore.queryDocuments(
        'usage',
        parentPath: 'users/$userId',
        orderBy: 'day',
        isDescending: true,
        limit: usageDays,
      );
      final deviceDocuments = await firestore.queryDocuments(
        'devices',
        parentPath: 'users/$userId',
        orderBy: 'lastSeen',
        isDescending: true,
      );
      final usageSettings = UsageSettingsModel(
        await firestore.getDocumentOrNull('config/usage'),
      ).toEntity();
      final hostDocuments = await firestore.queryDocuments(
        'hosts',
        equalField: 'owner',
        equalValue: userId,
      );

      return Result.success(
        UserDashboardEntity(
          profile: UserProfileModel(
            profileDocument,
            usageSettings: usageSettings,
          ).toEntity(),
          usage: UsagePeriodEntity(
            days: DailyUsageModel.fillDays(
              [
                for (final document in usageDocuments)
                  DailyUsageModel(document).toEntity(),
              ],
              today: DateTime.now().toUtc(),
              count: usageDays,
            ),
          ),
          devices: [
            for (final document in deviceDocuments)
              DeviceModel(document).toEntity(),
          ],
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
  Future<Result<void>> forgetDevice(String deviceId) async {
    try {
      final userId = await firestore.currentUserId();

      await firestore.deleteDocument('users/$userId/devices/$deviceId');

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
