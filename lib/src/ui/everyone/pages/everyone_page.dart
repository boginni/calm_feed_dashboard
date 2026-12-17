import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../dashboard/components/dashboard_failure_component.dart';
import '../../dashboard/components/dashboard_loading_component.dart';
import '../../navigation/components/card_columns_component.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../../usage/components/usage_chart_card.dart';
import '../components/everyone_totals_card.dart';
import '../controllers/everyone_controller.dart';
import '../controllers/everyone_store.dart';

class EveryonePage extends StatefulWidget {
  const EveryonePage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final EveryoneController controller;

  final NavigationController navigationController;

  @override
  State<EveryonePage> createState() => _EveryonePageState();
}

class _EveryonePageState extends State<EveryonePage> {
  EveryoneController get controller => widget.controller;

  EveryoneStore get store => controller.store;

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
          section: NavigationSectionEnum.everyone,
          isAdmin: navigation.isAdmin,
          title: l10n.everyone,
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
            EveryoneStoreInitialState() => const Offstage(),
            EveryoneStoreLoadingState() => const DashboardLoadingComponent(),
            EveryoneStoreSuccessState(:final usage) => CardColumnsComponent(
              left: [
                EveryoneTotalsCard(usage: usage),
                UsageChartCard(
                  usage: usage.usage,
                  title: l10n.last_x_days(usage.usage.days.length),
                ),
              ],
            ),
            EveryoneStoreFailureState() => DashboardFailureComponent(
              isSignedOut: false,
              onRetry: controller.init,
              onSignIn: controller.init,
            ),
          },
        );
      },
    );
  }
}
