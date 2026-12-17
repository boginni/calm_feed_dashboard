import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/ai_hosts_controller.dart';
import 'pages/ai_hosts_page.dart';

/// The signed-in user's own AI hosts: `/ai-hosts`.
class AiHostsRouteConfig extends AppRouteConfig {
  static const basePath = 'ai-hosts';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return AiHostsRoute();
  }
}

class AiHostsRoute extends AppRoute {
  AiHostsRoute();

  @override
  String toPath() => Uri(path: '/${AiHostsRouteConfig.basePath}').toString();

  @override
  Widget toScreen({Object? extra}) {
    return AiHostsPage(
      controller: AiHostsController(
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
