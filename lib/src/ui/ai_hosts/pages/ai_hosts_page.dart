import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dashboard_failures.dart';
import '../../auth/routes/sign_in_route.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../components/ai_hosts_failure_component.dart';
import '../components/ai_hosts_loading_component.dart';
import '../components/ai_hosts_success_component.dart';
import '../controllers/ai_hosts_controller.dart';
import '../controllers/ai_hosts_store.dart';

class AiHostsPage extends StatefulWidget {
  const AiHostsPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final AiHostsController controller;

  final NavigationController navigationController;

  @override
  State<AiHostsPage> createState() => _AiHostsPageState();
}

class _AiHostsPageState extends State<AiHostsPage> {
  AiHostsController get controller => widget.controller;

  AiHostsStore get store => controller.store;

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
        return NavigationFrameComponent(
          section: NavigationSectionEnum.aiHosts,
          isAdmin: navigation.isAdmin,
          title: l10n.ai_hosts,
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          actions: [
            IconButton(
              tooltip: l10n.refresh,
              icon: const Icon(Icons.refresh),
              onPressed: controller.refresh,
            ),
          ],
          body: switch (store.state) {
            AiHostsStoreInitialState() => const Offstage(),
            AiHostsStoreLoadingState() => const AiHostsLoadingComponent(),
            AiHostsStoreSuccessState(:final ownHosts) =>
              AiHostsSuccessComponent(
                ownHosts: ownHosts,
                onInInfrastructureChanged: controller.setInInfrastructure,
              ),
            AiHostsStoreFailureState(:final failure) => AiHostsFailureComponent(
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
