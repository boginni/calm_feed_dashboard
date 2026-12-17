import 'package:feature_auth/feature_auth.dart';

import '../../../domain/repositories/admin_repository.dart';
import 'navigation_store.dart';

class NavigationController {
  const NavigationController(
    this.repository,
    this.session, {
    required this.store,
  });

  final AdminRepository repository;

  final AuthSessionRepository session;

  final NavigationStore store;

  /// Whether the signed-in user is an admin, from a fresh token; once per account.
  Future<void> init() async {
    final userResult = await session.currentUser();
    final userId = userResult.isSuccess ? userResult.success?.id ?? '' : '';

    if (store.checkedUserId == userId) {
      return;
    }

    final adminResult = await repository.isAdmin();

    store.setAdmin(
      userId: userId,
      isAdmin: adminResult.isSuccess && adminResult.success,
    );
  }
}
