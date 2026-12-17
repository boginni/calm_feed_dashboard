import 'package:calm_feed_dashboard/src/domain/dashboard_failures.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/test_data_repository.dart';
import 'package:calm_feed_dashboard/src/ui/settings/controllers/test_data_action_enum.dart';
import 'package:calm_feed_dashboard/src/ui/settings/controllers/test_data_controller.dart';
import 'package:calm_feed_dashboard/src/ui/settings/controllers/test_data_store.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTestDataRepository extends Mock implements TestDataRepository {}

void main() {
  late MockTestDataRepository repository;
  late TestDataStore store;
  late TestDataController controller;

  setUp(() {
    repository = MockTestDataRepository();
    store = TestDataStore();
    controller = TestDataController(repository, store: store);
  });

  test(
    'given an admin '
    'when they clear their usage '
    'then only their usage is cleared, and it says so',
    () async {
      when(
        repository.clearMyUsage,
      ).thenAnswer((_) async => const Result.success());

      await controller.clear(TestDataActionEnum.myUsage);

      verify(repository.clearMyUsage).called(1);
      verifyNever(repository.clearEveryonesUsage);
      expect(store.clearedAction, TestDataActionEnum.myUsage);
      expect(store.runningAction, isNull);
    },
  );

  test(
    'given clearing fails '
    "when everyone's usage is cleared "
    'then it shows the failure, not a confirmation',
    () async {
      when(
        repository.clearEveryonesUsage,
      ).thenAnswer((_) async => const Result.failure(SignedOutFailure()));

      await controller.clear(TestDataActionEnum.everyonesUsage);

      expect(store.hasFailed, isTrue);
      expect(store.clearedAction, isNull);
    },
  );
}
