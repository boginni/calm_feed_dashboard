import 'package:calm_feed_dashboard/src/domain/dto/entities/relay_server_entity.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/admin_repository.dart';
import 'package:calm_feed_dashboard/src/domain/repositories/clipboard_repository.dart';
import 'package:calm_feed_dashboard/src/ui/admin/controllers/admin_controller.dart';
import 'package:calm_feed_dashboard/src/ui/admin/controllers/admin_store.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

class MockClipboardRepository extends Mock implements ClipboardRepository {}

void main() {
  late MockAdminRepository repository;
  late MockClipboardRepository clipboardRepository;
  late AdminStore store;
  late AdminController controller;

  setUpAll(() {
    registerFallbackValue(const RelayServerEntity(id: 'fallback'));
  });

  setUp(() {
    repository = MockAdminRepository();
    clipboardRepository = MockClipboardRepository();
    store = AdminStore();
    controller = AdminController(
      repository,
      clipboardRepository,
      store: store,
    );
    when(
      repository.isAdmin,
    ).thenAnswer((_) async => const Result.success(true));
    when(
      repository.loadDashboard,
    ).thenAnswer((_) async => Result.success(adminDashboard));
  });

  test(
    'given a relay in the list '
    'when the admin points users to it '
    'then its address becomes the one every extension uses',
    () async {
      when(
        () => repository.pointUsersToRelay(any()),
      ).thenAnswer((_) async => const Result.success());

      await controller.init();
      await controller.pointUsersTo(adminDashboard.relays.last);

      verify(
        () => repository.pointUsersToRelay('https://vps.example.com'),
      ).called(1);
    },
  );

  test(
    'given an address in the relay table '
    'when the admin copies it '
    'then the clipboard gets it and the page is told it was copied',
    () async {
      when(
        () => clipboardRepository.copyText(any()),
      ).thenAnswer((_) async => const Result.success());

      final isCopied = await controller.copyText('https://vps.example.com');

      expect(isCopied, isTrue);
      verify(
        () => clipboardRepository.copyText('https://vps.example.com'),
      ).called(1);
    },
  );
}
