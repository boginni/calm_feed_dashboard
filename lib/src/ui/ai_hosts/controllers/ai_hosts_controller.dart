import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/repositories/ai_hosts_repository.dart';
import 'ai_hosts_store.dart';

class AiHostsController {
  const AiHostsController(
    this.repository, {
    required this.store,
  });

  final AiHostsRepository repository;

  final AiHostsStore store;

  /// Shows what is already loaded, if anything, while it loads again.
  Future<void> init() async {
    if (store.state is! AiHostsStoreSuccessState) {
      store.state = AiHostsStoreState.loading();
    }

    await refresh();
  }

  /// Loads again without the loading screen.
  Future<void> refresh() async {
    final hostsResult = await repository.loadOwnAiHosts();

    if (hostsResult.isFailure) {
      store.state = AiHostsStoreState.failure(hostsResult.failure);

      if (hostsResult.failure is! SignedOutFailure) {
        hostsResult.failure.throwError();
      }

      return;
    }

    store.state = AiHostsStoreState.success(hostsResult.success);
  }

  Future<void> setInInfrastructure(
    HostEntity host,
    bool isInInfrastructure,
  ) async {
    if (store.isSaving) {
      return;
    }

    store.isSaving = true;

    final saveResult = await repository.setInInfrastructure(
      host.id,
      isInInfrastructure: isInInfrastructure,
    );

    await refresh();
    store.isSaving = false;

    if (saveResult.isFailure) {
      saveResult.failure.throwError();
    }
  }
}
