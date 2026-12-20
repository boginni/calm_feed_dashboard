import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dashboard_failures.dart';
import '../../domain/dto/entities/admin_dashboard_entity.dart';
import '../../domain/dto/entities/provider_config_entity.dart';
import '../../domain/dto/entities/relay_server_entity.dart';
import '../../domain/dto/entities/usage_period_entity.dart';
import '../../domain/dto/entities/usage_settings_entity.dart';
import '../../domain/dto/params/host_params_entity.dart';
import '../../domain/dto/params/user_access_params_entity.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/daily_usage_model.dart';
import '../dto/models/host_config_model.dart';
import '../dto/models/host_model.dart';
import '../dto/models/map_reading_format.dart';
import '../dto/models/provider_config_model.dart';
import '../dto/models/relay_server_model.dart';
import '../dto/models/relay_status_model.dart';
import '../dto/models/usage_settings_model.dart';
import '../dto/models/user_profile_model.dart';

class AdminRepositoryImpl implements AdminRepository {
  const AdminRepositoryImpl(
    this.firestore, {
    this.usageDays = 30,
    this.userCount = 200,
  });

  final FirestoreDatasource firestore;

  final int usageDays;

  final int userCount;

  @override
  Future<Result<bool>> isAdmin() async {
    try {
      final claims = await firestore.tokenClaims(isFresh: true);

      return Result.success(claims['admin'] == true);
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<AdminDashboardEntity>> loadDashboard() async {
    try {
      final claims = await firestore.tokenClaims(isFresh: true);

      if (claims['admin'] != true) {
        throw const NotAdminFailure();
      }

      final statsDocuments = await firestore.queryDocuments(
        'stats',
        orderBy: 'day',
        isDescending: true,
        limit: usageDays,
      );
      final relayDocument = await firestore.getDocument('status/relay');
      final userDocuments = await firestore.queryDocuments(
        'users',
        orderBy: 'lastSeen',
        isDescending: true,
        limit: userCount,
      );
      final providerDocuments = await firestore.queryDocuments('providers');
      final hostDocuments = await firestore.queryDocuments('hosts');
      final relayDocuments = await firestore.queryDocuments('relays');
      final relayConfig = await firestore.getDocument('config/relay');
      final usageSettings = UsageSettingsModel(
        await firestore.getDocumentOrNull('config/usage'),
      ).toEntity();
      final pointedUrl = relayConfig == null
          ? ''
          : MapReadingFormat(relayConfig.data).text('relayUrl');
      final relay = relayDocument == null
          ? null
          : RelayStatusModel(relayDocument).toEntity();
      final statuses = relay?.providers ?? const [];
      final providers = [
        for (final document in providerDocuments)
          ProviderConfigModel(
            document,
            status: statuses
                .where((status) => status.name == document.id)
                .firstOrNull,
          ).toEntity(),
      ]..sort((a, b) => a.order.compareTo(b.order));
      final globalDays = [
        for (final document in statsDocuments.reversed)
          DailyUsageModel(document).toGlobalEntity(),
      ];

      return Result.success(
        AdminDashboardEntity(
          usage: UsagePeriodEntity(
            days: DailyUsageModel.fillDays(
              [for (final day in globalDays) day.usage],
              today: DateTime.now().toUtc(),
              count: usageDays,
            ),
          ),
          days: globalDays,
          relay: relay,
          providers: providers,
          hosts: [
            for (final document in hostDocuments)
              HostModel(
                document.id,
                MapReadingFormat(document.data),
              ).toEntity(),
          ],
          relayUrl: pointedUrl,
          relays: RelayServerModel.pointedFirst([
            for (final document in relayDocuments)
              RelayServerModel(document, pointedUrl: pointedUrl).toEntity(),
          ]),
          usageSettings: usageSettings,
          users: [
            for (final document in userDocuments)
              UserProfileModel(
                document,
                usageSettings: usageSettings,
              ).toEntity(),
          ],
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveUserAccess(UserAccessParamsEntity params) async {
    try {
      await firestore.updateFields(
        'users/${params.userId}',
        params.hasCustomUsage
            ? {
                'customUsage': true,
                'allowedSources': UserProfileModel.idsOf(params.allowedSources),
                'monthlyLimit': params.monthlyLimit,
              }
            : {'customUsage': false},
      );

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveUsageSettings(UsageSettingsEntity settings) async {
    try {
      await firestore.updateFields(
        'config/usage',
        UsageSettingsModel.fieldsOf(settings),
        needsExistingDocument: false,
      );

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveProvider(ProviderConfigEntity provider) async {
    try {
      await firestore.updateFields(
        'providers/${provider.id}',
        ProviderConfigModel.fieldsOf(provider),
        needsExistingDocument: false,
      );

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveProviderKey(String providerId, String apiKey) async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;

      await firestore.updateFields(
        'providerKeys/$providerId',
        {'key': apiKey, 'updatedAt': now},
        needsExistingDocument: false,
      );
      await firestore.updateFields('providers/$providerId', {'keySetAt': now});

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> deleteProvider(String providerId) async {
    try {
      await firestore.deleteDocument('providerKeys/$providerId');
      await firestore.deleteDocument('providers/$providerId');

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveHost(HostParamsEntity params) async {
    try {
      await firestore.updateFields(
        'hosts/${params.id}',
        HostConfigModel(params).toFields(),
      );

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> deleteHost(String hostId) async {
    try {
      await firestore.deleteDocument('hosts/$hostId');

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveRelay(RelayServerEntity relay) async {
    try {
      final previousRelay = await firestore.getDocumentOrNull(
        'relays/${relay.id}',
      );
      final relayConfig = await firestore.getDocumentOrNull('config/relay');
      final previousUrl = RelayServerModel.trimmedOf(
        previousRelay == null
            ? ''
            : MapReadingFormat(previousRelay.data).text('url'),
      );
      final pointedUrl = RelayServerModel.trimmedOf(
        relayConfig == null
            ? ''
            : MapReadingFormat(relayConfig.data).text('relayUrl'),
      );
      final wasPointedTo = previousUrl.isNotEmpty && previousUrl == pointedUrl;
      final isUrlChanged = previousUrl != RelayServerModel.trimmedOf(relay.url);

      await firestore.updateFields(
        'relays/${relay.id}',
        RelayServerModel.fieldsOf(relay),
        needsExistingDocument: false,
      );

      if (wasPointedTo && isUrlChanged) {
        await firestore.updateFields(
          'config/relay',
          {'relayUrl': ''},
          needsExistingDocument: false,
        );
      }

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> deleteRelay(String relayId) async {
    try {
      final deletedRelay = await firestore.getDocumentOrNull('relays/$relayId');
      final relayConfig = await firestore.getDocumentOrNull('config/relay');
      final deletedUrl = RelayServerModel.trimmedOf(
        deletedRelay == null
            ? ''
            : MapReadingFormat(deletedRelay.data).text('url'),
      );
      final pointedUrl = RelayServerModel.trimmedOf(
        relayConfig == null
            ? ''
            : MapReadingFormat(relayConfig.data).text('relayUrl'),
      );
      final wasPointedTo = deletedUrl.isNotEmpty && deletedUrl == pointedUrl;

      await firestore.deleteDocument('relays/$relayId');

      if (wasPointedTo) {
        await firestore.updateFields(
          'config/relay',
          {'relayUrl': ''},
          needsExistingDocument: false,
        );
      }

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> pointUsersToRelay(String relayUrl) async {
    try {
      await firestore.updateFields(
        'config/relay',
        {'relayUrl': RelayServerModel.trimmedOf(relayUrl)},
        needsExistingDocument: false,
      );

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
