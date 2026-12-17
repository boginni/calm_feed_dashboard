import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/widgets.dart';

import '../admin/admin_route.dart';
import '../ai_hosts/ai_hosts_route.dart';
import '../dashboard/dashboard_route.dart';
import '../everyone/everyone_route.dart';
import '../privacy/privacy_route.dart';
import '../settings/settings_route.dart';
import 'navigation_section_enum.dart';

/// Opens a drawer page.
class NavigationSectionNavigator {
  const NavigationSectionNavigator();

  void open(BuildContext context, NavigationSectionEnum section) {
    context.goToRoute(switch (section) {
      NavigationSectionEnum.everyone => EveryoneRoute(),
      NavigationSectionEnum.yours => DashboardRoute(),
      NavigationSectionEnum.aiHosts => AiHostsRoute(),
      NavigationSectionEnum.privacy => PrivacyRoute(),
      NavigationSectionEnum.account => SettingsRoute(),
      NavigationSectionEnum.appearance => SettingsRoute(
        section: NavigationSectionEnum.appearance,
      ),
      NavigationSectionEnum.admin => AdminRoute(),
      NavigationSectionEnum.infrastructure => InfrastructureRoute(),
      NavigationSectionEnum.aiProviders => AiProvidersRoute(),
      NavigationSectionEnum.testData => SettingsRoute(
        section: NavigationSectionEnum.testData,
      ),
    });
  }
}
