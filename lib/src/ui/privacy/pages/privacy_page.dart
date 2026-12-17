import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dashboard_failures.dart';
import '../../auth/routes/sign_in_route.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../components/privacy_empty_component.dart';
import '../components/privacy_failure_component.dart';
import '../components/privacy_loading_component.dart';
import '../components/privacy_success_component.dart';
import '../controllers/privacy_controller.dart';
import '../controllers/privacy_store.dart';

class PrivacyPage extends StatefulWidget {
  const PrivacyPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final PrivacyController controller;

  final NavigationController navigationController;

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  PrivacyController get controller => widget.controller;

  PrivacyStore get store => controller.store;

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
          section: NavigationSectionEnum.privacy,
          isAdmin: navigation.isAdmin,
          title: l10n.audit_and_privacy,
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
            PrivacyStoreInitialState() => const Offstage(),
            PrivacyStoreLoadingState() => const PrivacyLoadingComponent(),
            PrivacyStoreEmptyState() => const PrivacyEmptyComponent(),
            PrivacyStoreSuccessState(:final choices) => PrivacySuccessComponent(
              choices: choices,
              isSaving: store.isSaving,
              onOwnPcsChanged: controller.setOwnPcsUsed,
              onGpuHostsChanged: controller.setGpuHostsAllowed,
              onProviderChanged: controller.setProviderAllowed,
              expandedProviderIds: store.expandedProviderIds,
              onToggleProviderDetails: controller.toggleProviderDetails,
            ),
            PrivacyStoreFailureState(:final failure) => PrivacyFailureComponent(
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
