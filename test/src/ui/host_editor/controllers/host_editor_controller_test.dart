import 'package:calm_feed_dashboard/src/domain/dto/params/host_params_entity.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/admin_repository.dart';
import 'package:calm_feed_dashboard/src/ui/host_editor/controllers/host_editor_controller.dart';
import 'package:calm_feed_dashboard/src/ui/host_editor/controllers/host_editor_store.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repository;
  late HostEditorStore store;

  setUpAll(() {
    registerFallbackValue(const HostParamsEntity(id: 'fallback', name: ''));
  });

  setUp(() {
    repository = MockAdminRepository();
    store = HostEditorStore();
    when(
      repository.loadDashboard,
    ).thenAnswer((_) async => Result.success(adminDashboard));
    when(
      () => repository.saveHost(any()),
    ).thenAnswer((_) async => const Result.success());
  });

  test(
    'given an AI host registered from the extension '
    'when it is put in the infrastructure and saved '
    'then it is saved shared, under its own id',
    () async {
      final controller = HostEditorController(
        repository,
        store: store,
        hostId: 'alice-pc',
      );
      await controller.init();

      controller.setShared(true);

      expect(await controller.save(), isTrue);

      final saved =
          verify(() => repository.saveHost(captureAny())).captured.single
              as HostParamsEntity;
      expect(saved.id, 'alice-pc');
      expect(saved.isShared, isTrue);
    },
  );

  test(
    'given an id that names no AI host '
    'when the editor opens '
    'then it fails instead of showing an empty form',
    () async {
      final controller = HostEditorController(
        repository,
        store: store,
        hostId: 'nobody-pc',
      );
      await controller.init();

      expect(store.state, isA<HostEditorStoreFailureState>());
    },
  );
}
