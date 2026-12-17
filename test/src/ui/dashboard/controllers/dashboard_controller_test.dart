import 'package:calm_feed_dashboard/src/domain/dashboard_failures.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/dashboard_repository.dart';
import 'package:calm_feed_dashboard/src/ui/dashboard/controllers/dashboard_controller.dart';
import 'package:calm_feed_dashboard/src/ui/dashboard/controllers/dashboard_store.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDashboardRepository extends Mock implements DashboardRepository {}

void main() {
  late MockDashboardRepository repository;
  late DashboardStore store;
  late DashboardController controller;

  setUp(() {
    repository = MockDashboardRepository();
    store = DashboardStore();
    controller = DashboardController(repository, store: store);
  });

  test(
    'given a signed-in user the relay never saw '
    'when the dashboard opens '
    'then it is empty',
    () async {
      when(
        repository.loadDashboard,
      ).thenAnswer((_) async => const Result.success(null));

      await controller.init();

      expect(store.state, isA<DashboardStoreEmptyState>());
    },
  );

  test(
    'given a signed-out user '
    'when the dashboard opens '
    'then it fails without throwing',
    () async {
      when(
        repository.loadDashboard,
      ).thenAnswer((_) async => const Result.failure(SignedOutFailure()));

      await controller.init();

      expect(store.state, isA<DashboardStoreFailureState>());
    },
  );
}
