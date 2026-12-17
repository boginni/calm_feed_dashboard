import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../auth/routes/sign_in_route.dart';
import '../dashboard/dashboard_route.dart';
import 'splash_controller.dart';
import 'splash_store.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    required this.controller,
    super.key,
  });

  final SplashController controller;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  SplashController get controller => widget.controller;

  SplashStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    store.addListener(openNextPage);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      controller.init();
    });
  }

  @override
  void dispose() {
    store.removeListener(openNextPage);
    super.dispose();
  }

  void openNextPage() {
    final state = store.state;

    if (state is! SplashStoreSuccessState || !mounted) {
      return;
    }

    if (state.isSignedIn) {
      context.goToRoute(DashboardRoute());
    } else {
      context.goToRoute(SignInRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
