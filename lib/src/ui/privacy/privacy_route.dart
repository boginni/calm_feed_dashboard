import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/privacy_controller.dart';
import 'pages/privacy_page.dart';

class PrivacyRouteConfig extends AppRouteConfig {
  static const basePath = 'privacy';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return PrivacyRoute();
  }
}

class PrivacyRoute extends AppRoute {
  PrivacyRoute();

  @override
  String toPath() => Uri(
    path: '/${PrivacyRouteConfig.basePath}',
  ).toString();

  @override
  Widget toScreen({Object? extra}) {
    return PrivacyPage(
      controller: PrivacyController(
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
