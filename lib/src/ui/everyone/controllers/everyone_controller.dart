import '../../../domain/repositories/global_usage_repository.dart';
import 'everyone_store.dart';

class EveryoneController {
  const EveryoneController(this.repository, {required this.store});

  final GlobalUsageRepository repository;

  final EveryoneStore store;

  /// Shows what is already loaded, if anything, while it loads again.
  Future<void> init() async {
    if (store.state is! EveryoneStoreSuccessState) {
      store.state = EveryoneStoreState.loading();
    }

    await refresh();
  }

  /// Loads again without the loading screen.
  Future<void> refresh() async {
    final usageResult = await repository.loadGlobalUsage();

    if (usageResult.isFailure) {
      store.state = EveryoneStoreState.failure(usageResult.failure);
      usageResult.failure.throwError();
    }

    store.state = EveryoneStoreState.success(usageResult.success);
  }
}
