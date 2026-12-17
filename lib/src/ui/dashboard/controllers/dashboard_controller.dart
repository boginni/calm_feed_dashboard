import '../../../domain/dashboard_failures.dart';
import '../../../domain/repositories/dashboard_repository.dart';
import 'dashboard_store.dart';

class DashboardController {
  final DashboardRepository repository;
  final DashboardStore store;

  const DashboardController(
    this.repository, {
    required this.store,
  });

  /// Shows what is already loaded, if anything, while it loads again.
  Future<void> init() async {
    if (store.state is! DashboardStoreSuccessState) {
      store.state = DashboardStoreState.loading();
    }

    await refresh();
  }

  /// Loads again without the loading screen.
  Future<void> refresh() async {
    final dashboardResult = await repository.loadDashboard();

    if (dashboardResult.isFailure) {
      store.state = DashboardStoreState.failure(dashboardResult.failure);

      if (dashboardResult.failure is! SignedOutFailure) {
        dashboardResult.failure.throwError();
      }

      return;
    }

    final dashboard = dashboardResult.success;

    store.state = dashboard == null
        ? DashboardStoreState.empty()
        : DashboardStoreState.success(dashboard);
  }

  Future<void> forgetDevice(String deviceId) async {
    if (store.isSaving) {
      return;
    }

    store.isSaving = true;

    final forgetResult = await repository.forgetDevice(deviceId);

    await refresh();
    store.isSaving = false;

    if (forgetResult.isFailure) {
      forgetResult.failure.throwError();
    }
  }
}
