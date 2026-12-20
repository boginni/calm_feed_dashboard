import 'dart:convert';

import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/provider_privacy_entity.dart';
import '../../../domain/repositories/admin_repository.dart';
import 'provider_editor_store.dart';
import 'provider_editor_tab_enum.dart';
import 'provider_form_error_enum.dart';
import 'provider_form_store.dart';

class ProviderEditorController {
  const ProviderEditorController(
    this.repository, {
    required this.store,
    required this.providerId,
  });

  final AdminRepository repository;

  final ProviderEditorStore store;

  /// Null to add an API; anything else must name one.
  final String? providerId;

  Future<void> init() async {
    store.state = ProviderEditorStoreState.loading();

    final dashboardResult = await repository.loadDashboard();

    if (dashboardResult.isFailure) {
      store.state = ProviderEditorStoreState.failure(dashboardResult.failure);

      final isExpected =
          dashboardResult.failure is NotAdminFailure ||
          dashboardResult.failure is SignedOutFailure;

      if (isExpected == false) {
        dashboardResult.failure.throwError();
      }

      return;
    }

    final dashboard = dashboardResult.success;
    final providers = dashboard.providers;
    final editedId = providerId;
    final editedProvider = providers
        .where((provider) => provider.id == editedId)
        .firstOrNull;
    final isUnknownId = editedId != null && editedProvider == null;

    if (isUnknownId) {
      store.state = ProviderEditorStoreState.failure(
        const InvalidRouteParamsFailure(),
      );

      return;
    }

    store.state = ProviderEditorStoreState.success(
      form: editedProvider == null
          ? ProviderFormStore(
              isNew: true,
              order: providers.isEmpty ? 0 : providers.last.order + 1,
              keyEnv: '',
              hasKey: false,
              isFree: true,
              isEnabled: true,
            )
          : _formOf(editedProvider),
      relays: dashboard.relays,
      takenIds: [for (final provider in providers) provider.id],
    );
  }

  ProviderFormStore? get _form => switch (store.state) {
    ProviderEditorStoreSuccessState(:final form) => form,
    _ => null,
  };

  void selectTab(ProviderEditorTabEnum tab) {
    _form?.selectedTab = tab;
  }

  void setFree(bool isFree) {
    _form?.isFree = isFree;
  }

  void setEnabled(bool isEnabled) {
    _form?.isEnabled = isEnabled;
  }

  void setRelay(String relayId) {
    _form?.relayId = relayId;
  }

  void setTest(bool isTest) {
    _form?.isTest = isTest;
  }

  void setTrainsOnData(bool? doesTrainOnData) {
    _form?.trainsOnData = doesTrainOnData;
  }

  /// Saves the API, and its key when one was typed; true when the editor can close. On a mistake it shows the
  /// tab that holds it.
  Future<bool> save() async {
    final currentState = store.state;

    if (currentState is! ProviderEditorStoreSuccessState) {
      return false;
    }

    final form = currentState.form;

    if (form.isSaving) {
      return false;
    }

    final id = form.idController.text.trim();
    final baseUrl = form.isTest
        ? ProviderConfigEntity.testAddress
        : form.baseUrlController.text.trim();
    final model = form.isTest
        ? ProviderConfigEntity.testModel
        : form.modelController.text.trim();
    final extraBodyResult = ProviderConfigEntity.extraBodyOf(
      form.extraBodyController.text,
    );
    final isTaken = form.isNew && currentState.takenIds.contains(id);
    final privacy = ProviderPrivacyEntity(
      company: form.companyController.text.trim(),
      privacyUrl: form.privacyUrlController.text.trim(),
      trainsOnData: form.trainsOnData,
      retention: form.retentionController.text.trim(),
      region: form.regionController.text.trim(),
    ).versionedAfter(form.privacy);
    final formError = switch (null) {
      _ when !ProviderConfigEntity.isValidId(id) =>
        ProviderFormErrorEnum.invalidId,
      _ when isTaken => ProviderFormErrorEnum.idTaken,
      _ when !ProviderConfigEntity.isValidAddress(baseUrl) =>
        ProviderFormErrorEnum.invalidUrl,
      _ when model.isEmpty => ProviderFormErrorEnum.missingModel,
      _ when extraBodyResult.isFailure =>
        ProviderFormErrorEnum.invalidExtraBody,
      _ when !ProviderPrivacyEntity.isValidUrl(privacy.privacyUrl) =>
        ProviderFormErrorEnum.invalidPrivacyUrl,
      _ => null,
    };

    form.error = formError;

    if (formError != null) {
      form.selectedTab = _tabOf(formError);

      return false;
    }

    form.isSaving = true;

    final saveResult = await repository.saveProvider(
      ProviderConfigEntity(
        id: id,
        isFree: form.isFree,
        baseUrl: baseUrl,
        model: model,
        dailyRequests: int.tryParse(form.dailyRequestsController.text.trim()),
        priceInPerMillion: _decimalOf(form.priceInController.text),
        priceOutPerMillion: _decimalOf(form.priceOutController.text),
        extraBody: extraBodyResult.success,
        isEnabled: form.isEnabled,
        order: form.order,
        keyEnv: form.keyEnv,
        privacy: privacy,
        isTest: form.isTest,
        resultLifetimeSeconds: form.resultLifetimeSeconds,
        relayId: form.relayId,
      ),
    );
    final apiKey = form.keyController.text.trim();
    final hasNoKeyToSave = saveResult.isFailure || apiKey.isEmpty;
    final keyResult = hasNoKeyToSave
        ? saveResult
        : await repository.saveProviderKey(id, apiKey);

    form.isSaving = false;

    if (keyResult.isFailure) {
      keyResult.failure.throwError();
    }

    return true;
  }

  /// Removes the API and its key; true when the editor can close.
  Future<bool> delete() async {
    final editedId = providerId;

    if (editedId == null) {
      return false;
    }

    final deleteResult = await repository.deleteProvider(editedId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    return true;
  }

  ProviderFormStore _formOf(ProviderConfigEntity provider) {
    return ProviderFormStore(
      isNew: false,
      order: provider.order,
      keyEnv: provider.keyEnv,
      hasKey: provider.hasKey,
      isFree: provider.isFree,
      isEnabled: provider.isEnabled,
      id: provider.id,
      baseUrl: provider.baseUrl,
      model: provider.model,
      dailyRequests: provider.dailyRequests?.toString() ?? '',
      priceInPerMillion: _priceText(provider.priceInPerMillion),
      priceOutPerMillion: _priceText(provider.priceOutPerMillion),
      extraBody: provider.extraBody.isEmpty
          ? ''
          : jsonEncode(provider.extraBody),
      privacy: provider.privacy,
      isTest: provider.isTest,
      resultLifetimeSeconds: provider.resultLifetimeSeconds,
      relayId: provider.relayId,
    );
  }

  ProviderEditorTabEnum _tabOf(ProviderFormErrorEnum formError) {
    return switch (formError) {
      ProviderFormErrorEnum.invalidId ||
      ProviderFormErrorEnum.idTaken => ProviderEditorTabEnum.general,
      ProviderFormErrorEnum.invalidUrl ||
      ProviderFormErrorEnum.missingModel ||
      ProviderFormErrorEnum.invalidExtraBody =>
        ProviderEditorTabEnum.connection,
      ProviderFormErrorEnum.invalidPrivacyUrl => ProviderEditorTabEnum.privacy,
    };
  }

  String _priceText(double price) => price == 0 ? '' : '$price';

  double _decimalOf(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.')) ?? 0;
}
