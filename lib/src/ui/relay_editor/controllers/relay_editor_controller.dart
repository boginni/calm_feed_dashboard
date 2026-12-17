import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/repositories/admin_repository.dart';
import 'relay_editor_store.dart';
import 'relay_form_error_enum.dart';
import 'relay_form_store.dart';

class RelayEditorController {
  const RelayEditorController(
    this.repository, {
    required this.store,
    required this.relayId,
  });

  final AdminRepository repository;

  final RelayEditorStore store;

  /// Null to add a relay server; anything else must name one.
  final String? relayId;

  Future<void> init() async {
    store.state = RelayEditorStoreState.loading();

    final dashboardResult = await repository.loadDashboard();

    if (dashboardResult.isFailure) {
      store.state = RelayEditorStoreState.failure(dashboardResult.failure);

      final isExpected =
          dashboardResult.failure is NotAdminFailure ||
          dashboardResult.failure is SignedOutFailure;

      if (isExpected == false) {
        dashboardResult.failure.throwError();
      }

      return;
    }

    final relays = dashboardResult.success.relays;
    final editedId = relayId;
    final editedRelay = relays
        .where((relay) => relay.id == editedId)
        .firstOrNull;
    final isUnknownId = editedId != null && editedRelay == null;

    if (isUnknownId) {
      store.state = RelayEditorStoreState.failure(
        const InvalidRouteParamsFailure(),
      );

      return;
    }

    store.state = RelayEditorStoreState.success(
      form: editedRelay == null
          ? RelayFormStore(isNew: true)
          : RelayFormStore(
              isNew: false,
              id: editedRelay.id,
              name: editedRelay.name,
              url: editedRelay.url,
            ),
      takenIds: [for (final relay in relays) relay.id],
    );
  }

  /// Saves the relay server; true when the editor can close.
  Future<bool> save() async {
    final currentState = store.state;

    if (currentState is! RelayEditorStoreSuccessState) {
      return false;
    }

    final form = currentState.form;

    if (form.isSaving) {
      return false;
    }

    final id = form.idController.text.trim().toLowerCase();
    final name = form.nameController.text.trim();
    final url = form.urlController.text.trim();
    final isTaken = form.isNew && currentState.takenIds.contains(id);
    final isInvalidAddress =
        url.isNotEmpty && !RelayServerEntity.isValidAddress(url);

    form.error = switch (null) {
      _ when !ProviderConfigEntity.isValidId(id) =>
        RelayFormErrorEnum.invalidId,
      _ when isTaken => RelayFormErrorEnum.idTaken,
      _ when name.isEmpty => RelayFormErrorEnum.missingName,
      _ when isInvalidAddress => RelayFormErrorEnum.invalidAddress,
      _ => null,
    };

    if (form.error != null) {
      return false;
    }

    form.isSaving = true;

    final saveResult = await repository.saveRelay(
      RelayServerEntity(id: id, name: name, url: url),
    );

    form.isSaving = false;

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }

    return true;
  }

  /// Forgets the relay server; true when the editor can close.
  Future<bool> delete() async {
    final editedId = relayId;

    if (editedId == null) {
      return false;
    }

    final deleteResult = await repository.deleteRelay(editedId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    return true;
  }
}
