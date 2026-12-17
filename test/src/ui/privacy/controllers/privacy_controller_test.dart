import 'package:calm_feed_dashboard/src/domain/dashboard_failures.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/privacy_choices_entity.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/privacy_repository.dart';
import 'package:calm_feed_dashboard/src/ui/privacy/controllers/privacy_controller.dart';
import 'package:calm_feed_dashboard/src/ui/privacy/controllers/privacy_store.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPrivacyRepository extends Mock implements PrivacyRepository {}

void main() {
  late MockPrivacyRepository repository;
  late PrivacyStore store;
  late PrivacyController controller;

  setUp(() {
    repository = MockPrivacyRepository();
    store = PrivacyStore();
    controller = PrivacyController(repository, store: store);
  });

  test(
    'given a signed-out user '
    'when the page opens '
    'then it fails without throwing',
    () async {
      when(
        repository.loadPrivacyChoices,
      ).thenAnswer((_) async => const Result.failure(SignedOutFailure()));

      await controller.init();

      expect(store.state, isA<PrivacyStoreFailureState>());
    },
  );

  test(
    'given the page '
    'when the user turns Calm Feed GPU Hosts on '
    'then only that consent is saved, and it reloads',
    () async {
      when(
        repository.loadPrivacyChoices,
      ).thenAnswer((_) async => const Result.success(PrivacyChoicesEntity()));
      when(
        () => repository.saveGpuHostsConsent(isAllowed: true),
      ).thenAnswer((_) async => const Result.success());

      await controller.init();
      await controller.setGpuHostsAllowed(true);

      verify(() => repository.saveGpuHostsConsent(isAllowed: true)).called(1);
      verifyNever(() => repository.saveOwnPcsUse(isUsed: any(named: 'isUsed')));
      verify(repository.loadPrivacyChoices).called(2);
      expect(store.isSaving, isFalse);
    },
  );

  test(
    'given an AI provider with its details closed '
    'when the user opens them and closes them again '
    'then only that provider was open, and then none is',
    () {
      controller.toggleProviderDetails('groq-free');

      expect(store.expandedProviderIds, {'groq-free'});

      controller.toggleProviderDetails('groq-free');

      expect(store.expandedProviderIds, isEmpty);
    },
  );
}
