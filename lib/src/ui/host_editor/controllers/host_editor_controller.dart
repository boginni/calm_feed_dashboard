import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/params/host_params_entity.dart';
import '../../../domain/repositories/admin_repository.dart';
import 'host_editor_store.dart';
import 'host_form_error_enum.dart';
import 'host_form_store.dart';

class HostEditorController {
  const HostEditorController(
    this.repository, {
    required this.store,
    required this.hostId,
  });

  final AdminRepository repository;

  final HostEditorStore store;

  /// Must name an AI host.
  final String hostId;

  Future<void> init() async {
    store.state = HostEditorStoreState.loading();

    final dashboardResult = await repository.loadDashboard();

    if (dashboardResult.isFailure) {
      store.state = HostEditorStoreState.failure(dashboardResult.failure);

      final isExpected =
          dashboardResult.failure is NotAdminFailure ||
          dashboardResult.failure is SignedOutFailure;

      if (isExpected == false) {
        dashboardResult.failure.throwError();
      }

      return;
    }

    final dashboard = dashboardResult.success;
    final editedHost = dashboard.hosts
        .where((host) => host.id == hostId)
        .firstOrNull;

    if (editedHost == null) {
      store.state = HostEditorStoreState.failure(
        const InvalidRouteParamsFailure(),
      );

      return;
    }

    store.state = HostEditorStoreState.success(
      form: _formOf(editedHost),
      users: dashboard.users,
      relays: dashboard.relays,
    );
  }

  HostFormStore? get _form => switch (store.state) {
    HostEditorStoreSuccessState(:final form) => form,
    _ => null,
  };

  void setOwner(String ownerId) {
    _form?.ownerId = ownerId;
  }

  void setShared(bool isShared) {
    _form?.isShared = isShared;
  }

  void setRelay(String relayId) {
    _form?.relayId = relayId;
  }

  void setEnabled(bool isEnabled) {
    _form?.isEnabled = isEnabled;
  }

  /// Saves the AI host; true when it was saved.
  Future<bool> save() async {
    final currentState = store.state;

    if (currentState is! HostEditorStoreSuccessState) {
      return false;
    }

    final form = currentState.form;

    if (form.isSaving) {
      return false;
    }

    final name = form.nameController.text.trim();

    form.error = name.isEmpty ? HostFormErrorEnum.missingName : null;

    if (form.error != null) {
      return false;
    }

    form.isSaving = true;

    final params = HostParamsEntity(
      id: hostId,
      name: name,
      ownerId: form.ownerId,
      isShared: form.isShared,
      isEnabled: form.isEnabled,
      relayId: form.relayId,
    );

    final saveResult = await repository.saveHost(params);

    form.isSaving = false;

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }

    return true;
  }

  /// Removes the AI host; true when the editor can close.
  Future<bool> delete() async {
    final deleteResult = await repository.deleteHost(hostId);

    if (deleteResult.isFailure) {
      deleteResult.failure.throwError();
    }

    return true;
  }

  HostFormStore _formOf(HostEntity host) {
    return HostFormStore(
      ownerId: host.ownerId,
      isShared: host.isShared,
      isEnabled: host.isEnabled,
      id: host.id,
      name: host.name,
      relayId: host.relayId,
    );
  }
}
