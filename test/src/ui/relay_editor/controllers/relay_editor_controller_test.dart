import 'package:calm_feed_dashboard/src/domain/dashboard_failures.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/relay_server_entity.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/admin_repository.dart';
import 'package:calm_feed_dashboard/src/ui/relay_editor/controllers/relay_editor_controller.dart';
import 'package:calm_feed_dashboard/src/ui/relay_editor/controllers/relay_editor_store.dart';
import 'package:calm_feed_dashboard/src/ui/relay_editor/controllers/relay_form_error_enum.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repository;
  late RelayEditorStore store;

  setUpAll(() {
    registerFallbackValue(const RelayServerEntity(id: 'fallback'));
  });

  setUp(() {
    repository = MockAdminRepository();
    store = RelayEditorStore();
    when(
      repository.loadDashboard,
    ).thenAnswer((_) async => Result.success(adminDashboard));
  });

  RelayEditorController controllerFor(String? relayId) {
    return RelayEditorController(repository, store: store, relayId: relayId);
  }

  RelayEditorStoreSuccessState loadedState() {
    return store.state as RelayEditorStoreSuccessState;
  }

  test(
    'given a new relay whose id is taken '
    'when it is saved '
    'then it is refused and nothing is saved',
    () async {
      final controller = controllerFor(null);

      await controller.init();
      loadedState().form.idController.text = 'home-pc';
      loadedState().form.nameController.text = 'Another';

      expect(await controller.save(), isFalse);
      expect(loadedState().form.error, RelayFormErrorEnum.idTaken);
      verifyNever(() => repository.saveRelay(any()));
    },
  );

  test(
    'given an address without http '
    'when a relay is saved '
    'then the address is refused',
    () async {
      final controller = controllerFor(null);

      await controller.init();
      loadedState().form.idController.text = 'office';
      loadedState().form.nameController.text = 'Office';
      loadedState().form.urlController.text = 'relay.office';

      expect(await controller.save(), isFalse);
      expect(loadedState().form.error, RelayFormErrorEnum.invalidAddress);
    },
  );

  test(
    'given a link to a relay that does not exist '
    'when the editor opens '
    'then it fails with invalid route params',
    () async {
      await controllerFor('nowhere').init();

      final failureState = store.state as RelayEditorStoreFailureState;

      expect(failureState.failure, isA<InvalidRouteParamsFailure>());
    },
  );

  test(
    'given an existing relay '
    'when the editor opens '
    'then its name and address are in the form',
    () async {
      await controllerFor('vps').init();

      expect(loadedState().form.nameController.text, 'VPS');
      expect(loadedState().form.urlController.text, 'https://vps.example.com');
    },
  );
}
