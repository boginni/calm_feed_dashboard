import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/dashboard_controller.dart';
import 'pages/dashboard_page.dart';

class DashboardRouteConfig extends AppRouteConfig {
  static const basePath = 'dashboard';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return DashboardRoute();
  }
}

class DashboardRoute extends AppRoute {
  DashboardRoute();

  @override
  String toPath() => Uri(
    path: '/${DashboardRouteConfig.basePath}',
  ).toString();

  @override
  Widget toScreen({Object? extra}) {
    return DashboardPage(
      controller: DashboardController(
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
