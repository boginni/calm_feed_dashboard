import 'package:calm_feed_dashboard/src/domain/dashboard_failures.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_config_entity.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/admin_repository.dart';
import 'package:calm_feed_dashboard/src/ui/provider_editor/controllers/provider_editor_controller.dart';
import 'package:calm_feed_dashboard/src/ui/provider_editor/controllers/provider_editor_store.dart';
import 'package:calm_feed_dashboard/src/ui/provider_editor/controllers/provider_editor_tab_enum.dart';
import 'package:calm_feed_dashboard/src/ui/provider_editor/controllers/provider_form_error_enum.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repository;
  late ProviderEditorStore store;

  setUpAll(() {
    registerFallbackValue(const ProviderConfigEntity(id: 'fallback'));
  });

  setUp(() {
    repository = MockAdminRepository();
    store = ProviderEditorStore();
    when(
      repository.loadDashboard,
    ).thenAnswer((_) async => Result.success(adminDashboard));
    when(
      () => repository.saveProvider(any()),
    ).thenAnswer((_) async => const Result.success());
    when(
      () => repository.saveProviderKey(any(), any()),
    ).thenAnswer((_) async => const Result.success());
  });

  ProviderEditorController controllerFor(String? providerId) {
    return ProviderEditorController(
      repository,
      store: store,
      providerId: providerId,
    );
  }

  ProviderEditorStoreSuccessState loadedState() {
    return store.state as ProviderEditorStoreSuccessState;
  }

  test(
    'given a new API with a bad address, typed on the general tab '
    'when it is saved '
    'then nothing is saved and the connection tab, which holds the mistake, opens',
    () async {
      final controller = controllerFor(null);

      await controller.init();

      final form = loadedState().form;

      form.idController.text = 'mistral';
      form.baseUrlController.text = 'api.mistral.ai';
      form.modelController.text = 'mistral-small';

      expect(await controller.save(), isFalse);
      expect(form.error, ProviderFormErrorEnum.invalidUrl);
      expect(form.selectedTab, ProviderEditorTabEnum.connection);
      verifyNever(() => repository.saveProvider(any()));
    },
  );

  test(
    'given an existing API and a new key '
    'when it is saved '
    'then the API and its key are both saved',
    () async {
      final controller = controllerFor('groq-free');

      await controller.init();
      loadedState().form.keyController.text = 'gsk_secret';

      expect(await controller.save(), isTrue);
      verify(() => repository.saveProvider(any())).called(1);
      verify(
        () => repository.saveProviderKey('groq-free', 'gsk_secret'),
      ).called(1);
    },
  );

  test(
    'given a link to an API that does not exist '
    'when the editor opens '
    'then it fails with invalid route params',
    () async {
      await controllerFor('').init();

      final failureState = store.state as ProviderEditorStoreFailureState;

      expect(failureState.failure, isA<InvalidRouteParamsFailure>());
    },
  );
}
