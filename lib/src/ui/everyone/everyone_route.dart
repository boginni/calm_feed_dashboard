import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/everyone_controller.dart';
import 'pages/everyone_page.dart';

class EveryoneRouteConfig extends AppRouteConfig {
  static const basePath = 'everyone';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return EveryoneRoute();
  }
}

class EveryoneRoute extends AppRoute {
  EveryoneRoute();

  @override
  String toPath() => Uri(path: '/${EveryoneRouteConfig.basePath}').toString();

  @override
  Widget toScreen({Object? extra}) {
    return EveryonePage(
      controller: EveryoneController(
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
