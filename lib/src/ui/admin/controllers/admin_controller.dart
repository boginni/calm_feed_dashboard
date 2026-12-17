import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/audit_source_enum.dart';
import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import '../../../domain/dto/entities/usage_settings_entity.dart';
import '../../../domain/dto/params/host_params_entity.dart';
import '../../../domain/dto/params/user_access_params_entity.dart';
import '../../../domain/repositories/admin_repository.dart';
import '../../../domain/repositories/clipboard_repository.dart';
import 'admin_store.dart';
import 'user_access_store.dart';

class AdminController {
  final AdminRepository repository;
  final ClipboardRepository clipboardRepository;
  final AdminStore store;

  const AdminController(
    this.repository,
    this.clipboardRepository, {
    required this.store,
  });

  /// Shows what is already loaded, if anything, while it loads again.
  Future<void> init() async {
    if (store.state is! AdminStoreSuccessState) {
      store.state = AdminStoreState.loading();
    }

    await refresh();
  }

  Future<void> refresh() async {
    final dashboardResult = await repository.loadDashboard();

    if (dashboardResult.isFailure) {
      store.state = AdminStoreState.failure(dashboardResult.failure);

      if (dashboardResult.failure is! NotAdminFailure &&
          dashboardResult.failure is! SignedOutFailure) {
        dashboardResult.failure.throwError();
      }

      return;
    }

    store.state = AdminStoreState.success(dashboardResult.success);
  }

  void editAccess(UserProfileEntity user) {
    store.editedAccess = UserAccessStore(
      userId: user.id,
      email: user.email,
      allowedSources: {...user.allowedSources},
      monthlyLimit: user.monthlyLimit?.toString() ?? '',
      hasCustomUsage: user.hasCustomUsage,
    );
  }

  void editUsageSettings(UsageSettingsEntity settings) {
    store.editedAccess = UserAccessStore(
      userId: '',
      email: '',
      allowedSources: {...settings.allowedSources},
      monthlyLimit: settings.monthlyLimit?.toString() ?? '',
    );
  }

  void setCustomUsage(bool hasCustomUsage) {
    store.editedAccess?.hasCustomUsage = hasCustomUsage;
  }

  void setSourceAllowed(AuditSourceEnum source, bool isAllowed) {
    final access = store.editedAccess;

    if (access == null) {
      return;
    }

    final sources = {...access.allowedSources};

    if (isAllowed) {
      sources.add(source);
    } else {
      sources.remove(source);
    }

    access.allowedSources = sources;
  }

  /// Saves the access dialog; true when it can close.
  Future<bool> saveAccess() async {
    final access = store.editedAccess;

    if (access == null || access.isSaving) {
      return false;
    }

    access.isSaving = true;

    final allowedSources = access.allowedSources.toList();
    final monthlyLimit = int.tryParse(access.limitController.text.trim());
    final saveResult = access.isForEveryone
        ? await repository.saveUsageSettings(
            UsageSettingsEntity(
              allowedSources: allowedSources,
              monthlyLimit: monthlyLimit,
            ),
          )
        : await repository.saveUserAccess(
            UserAccessParamsEntity(
              userId: access.userId,
              allowedSources: allowedSources,
              monthlyLimit: monthlyLimit,
              hasCustomUsage: access.hasCustomUsage ?? true,
            ),
          );

    access.isSaving = false;

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }

    await refresh();

    return true;
  }

  void closeAccess() {
    store.editedAccess = null;
  }

  Future<void> setProviderEnabled(
    ProviderConfigEntity provider,
    bool isEnabled,
  ) async {
    final saveResult = await repository.saveProvider(
      ProviderConfigEntity(
        id: provider.id,
        isFree: provider.isFree,
        baseUrl: provider.baseUrl,
        model: provider.model,
        dailyRequests: provider.dailyRequests,
        priceInPerMillion: provider.priceInPerMillion,
        priceOutPerMillion: provider.priceOutPerMillion,
        extraBody: provider.extraBody,
        isEnabled: isEnabled,
        order: provider.order,
        keyEnv: provider.keyEnv,
        privacy: provider.privacy,
        isTest: provider.isTest,
        resultLifetimeSeconds: provider.resultLifetimeSeconds,
        relayId: provider.relayId,
      ),
    );

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }

    await refresh();
  }

  Future<void> deleteProvider(String providerId) async {
    final deleteResult = await repository.deleteProvider(providerId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    await refresh();
  }

  Future<void> setHostEnabled(HostEntity host, bool isEnabled) async {
    final saveResult = await repository.saveHost(
      HostParamsEntity(
        id: host.id,
        name: host.name,
        ownerId: host.ownerId,
        isShared: host.isShared,
        isEnabled: isEnabled,
        relayId: host.relayId,
      ),
    );

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }

    await refresh();
  }

  Future<void> deleteHost(String hostId) async {
    final deleteResult = await repository.deleteHost(hostId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    await refresh();
  }

  Future<void> deleteRelay(String relayId) async {
    final deleteResult = await repository.deleteRelay(relayId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    await refresh();
  }

  /// Sends every extension to this relay.
  Future<void> pointUsersTo(RelayServerEntity relay) async {
    final pointResult = await repository.pointUsersToRelay(relay.url);

    if (pointResult.isFailure) {
      pointResult.failure.throwError();
    }

    await refresh();
  }

  /// Copies an id, an address or a model name; true when it was copied.
  Future<bool> copyText(String text) async {
    final copyResult = await clipboardRepository.copyText(text);

    if (copyResult.isFailure) {
      copyResult.failure.throwError();
    }

    return true;
  }
}
