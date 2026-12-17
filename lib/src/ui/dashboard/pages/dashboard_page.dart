import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dashboard_failures.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../../auth/routes/sign_in_route.dart';
import '../components/dashboard_empty_component.dart';
import '../components/dashboard_failure_component.dart';
import '../components/dashboard_loading_component.dart';
import '../components/dashboard_success_component.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/dashboard_store.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final DashboardController controller;

  final NavigationController navigationController;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DashboardController get controller => widget.controller;

  DashboardStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      widget.navigationController.init();
      controller.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigation = widget.navigationController.store;

    return ListenableBuilder(
      listenable: Listenable.merge([store, navigation]),
      builder: (context, child) {
        final state = store.state;

        return NavigationFrameComponent(
          section: NavigationSectionEnum.yours,
          isAdmin: navigation.isAdmin,
          title: l10n.your_usage,
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          actions: [
            IconButton(
              tooltip: l10n.refresh,
              icon: const Icon(Icons.refresh),
              onPressed: controller.refresh,
            ),
          ],
          body: switch (state) {
            DashboardStoreInitialState() => const Offstage(),
            DashboardStoreLoadingState() => const DashboardLoadingComponent(),
            DashboardStoreEmptyState() => const DashboardEmptyComponent(),
            DashboardStoreSuccessState(:final dashboard) =>
              DashboardSuccessComponent(
                dashboard: dashboard,
                isSaving: store.isSaving,
                onForgetDevice: controller.forgetDevice,
              ),
            DashboardStoreFailureState(:final failure) =>
              DashboardFailureComponent(
                isSignedOut: failure is SignedOutFailure,
                onRetry: controller.init,
                onSignIn: () => context.goToRoute(SignInRoute()),
              ),
          },
        );
      },
    );
  }
}
