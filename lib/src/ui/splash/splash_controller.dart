import 'package:feature_auth/feature_auth.dart';

import '../app/controllers/app_controller.dart';
import 'splash_store.dart';

class SplashController {
  final SplashStore store;
  final AppController appController;
  final AuthSessionRepository session;

  const SplashController(
    this.appController,
    this.session, {
    required this.store,
  });

  Future<void> init() async {
    store.state = SplashStoreState.loading();
    await appController.init();

    final userResult = await session.currentUser();

    store.state = SplashStoreState.success(
      isSignedIn: userResult.isSuccess && userResult.success != null,
    );
  }
}
