import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/repositories/privacy_repository.dart';
import 'privacy_store.dart';

class PrivacyController {
  final PrivacyRepository repository;
  final PrivacyStore store;

  const PrivacyController(
    this.repository, {
    required this.store,
  });

  /// Shows what is already loaded, if anything, while it loads again.
  Future<void> init() async {
    if (store.state is! PrivacyStoreSuccessState) {
      store.state = PrivacyStoreState.loading();
    }

    await refresh();
  }

  /// Loads again without the loading screen.
  Future<void> refresh() async {
    final choicesResult = await repository.loadPrivacyChoices();

    if (choicesResult.isFailure) {
      store.state = PrivacyStoreState.failure(choicesResult.failure);

      if (choicesResult.failure is! SignedOutFailure) {
        choicesResult.failure.throwError();
      }

      return;
    }

    final choices = choicesResult.success;

    store.state = choices == null
        ? PrivacyStoreState.empty()
        : PrivacyStoreState.success(choices);
  }

  Future<void> setProviderAllowed(
    ProviderConfigEntity provider,
    bool isAllowed,
  ) => _saveChoice(
    () => repository.saveProviderConsent(provider, isAllowed: isAllowed),
  );

  Future<void> setGpuHostsAllowed(bool isAllowed) =>
      _saveChoice(() => repository.saveGpuHostsConsent(isAllowed: isAllowed));

  Future<void> setOwnPcsUsed(bool isUsed) =>
      _saveChoice(() => repository.saveOwnPcsUse(isUsed: isUsed));

  void toggleProviderDetails(String providerId) {
    final expandedIds = {...store.expandedProviderIds};
    final isExpanded = expandedIds.contains(providerId);

    if (isExpanded) {
      expandedIds.remove(providerId);
    } else {
      expandedIds.add(providerId);
    }

    store.expandedProviderIds = expandedIds;
  }

  Future<void> _saveChoice(Future<Result<void>> Function() saveChoice) async {
    if (store.state is! PrivacyStoreSuccessState || store.isSaving) {
      return;
    }

    store.isSaving = true;

    final saveResult = await saveChoice();

    await refresh();
    store.isSaving = false;

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }
  }
}
