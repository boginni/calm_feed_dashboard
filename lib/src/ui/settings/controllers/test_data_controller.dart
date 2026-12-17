import '../../../domain/repositories/test_data_repository.dart';
import 'test_data_action_enum.dart';
import 'test_data_store.dart';

class TestDataController {
  const TestDataController(this.repository, {required this.store});

  final TestDataRepository repository;

  final TestDataStore store;

  Future<void> clear(TestDataActionEnum action) async {
    if (store.runningAction != null) {
      return;
    }

    store.runningAction = action;
    store.clearedAction = null;
    store.hasFailed = false;

    final clearResult = switch (action) {
      TestDataActionEnum.myUsage => await repository.clearMyUsage(),
      TestDataActionEnum.everyonesUsage =>
        await repository.clearEveryonesUsage(),
    };

    store.runningAction = null;
    store.hasFailed = clearResult.isFailure;
    store.clearedAction = clearResult.isFailure ? null : action;
  }
}
