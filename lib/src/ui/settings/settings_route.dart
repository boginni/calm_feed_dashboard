import 'package:custom_go_router/custom_go_router.dart';
import 'package:feature_auth_settings/feature_auth_settings.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../auth/app_auth_settings.dart';
import '../navigation/controllers/navigation_controller.dart';
import '../navigation/navigation_section_enum.dart';
import 'controllers/settings_controller.dart';
import 'controllers/settings_store.dart';
import 'controllers/test_data_controller.dart';
import 'pages/settings_page.dart';

/// Account: `/settings`.
class SettingsRouteConfig extends AppRouteConfig {
  static const basePath = 'settings';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return SettingsRoute();
  }
}

/// Appearance: `/appearance`.
class AppearanceRouteConfig extends AppRouteConfig {
  static const basePath = 'appearance';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return SettingsRoute(section: NavigationSectionEnum.appearance);
  }
}

/// Test data, for admins: `/test-data`.
class TestDataRouteConfig extends AppRouteConfig {
  static const basePath = 'test-data';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return SettingsRoute(section: NavigationSectionEnum.testData);
  }
}

/// Account, Appearance or Test data: each its own page in the drawer, with its own path.
class SettingsRoute extends AppRoute {
  SettingsRoute({this.section = NavigationSectionEnum.account});

  final NavigationSectionEnum section;

  @override
  String toPath() => switch (section) {
    NavigationSectionEnum.appearance => '/${AppearanceRouteConfig.basePath}',
    NavigationSectionEnum.testData => '/${TestDataRouteConfig.basePath}',
    _ => '/${SettingsRouteConfig.basePath}',
  };

  @override
  Widget toScreen({Object? extra}) {
    final store = AppDependencies.get<SettingsStore>();

    return SettingsPage(
      section: section,
      controller: SettingsController(
        AppDependencies.get(),
        store: store,
        accountController: AccountSettingsController(
          AppDependencies.get(),
          store: store.account,
        ),
      ),
      authSettings: const AppAuthSettings().view,
      testDataController: TestDataController(
        AppDependencies.get(),
        store: AppDependencies.get(),
      ),
      navigationController: NavigationController(
        AppDependencies.get(),
        AppDependencies.get(),
        store: AppDependencies.get(),
      ),
    );
  }
}
