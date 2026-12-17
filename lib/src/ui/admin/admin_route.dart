import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import '../navigation/navigation_section_enum.dart';
import 'controllers/admin_controller.dart';
import 'pages/admin_page.dart';

class AdminRouteConfig extends AppRouteConfig {
  static const basePath = 'admin';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return AdminRoute();
  }
}

/// The relay, totals, the usage settings and the users.
class AdminRoute extends AppRoute {
  AdminRoute();

  @override
  String toPath() => Uri(path: '/${AdminRouteConfig.basePath}').toString();

  @override
  Widget toScreen({Object? extra}) {
    return AdminPage(
      section: NavigationSectionEnum.admin,
      controller: AdminController(
        AppDependencies.get(),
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

class InfrastructureRouteConfig extends AppRouteConfig {
  static const basePath = 'infrastructure';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return InfrastructureRoute();
  }
}

/// The relay servers and the PCs that lend their GPU.
class InfrastructureRoute extends AppRoute {
  InfrastructureRoute();

  @override
  String toPath() =>
      Uri(path: '/${InfrastructureRouteConfig.basePath}').toString();

  @override
  Widget toScreen({Object? extra}) {
    return AdminPage(
      section: NavigationSectionEnum.infrastructure,
      controller: AdminController(
        AppDependencies.get(),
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

class AiProvidersRouteConfig extends AppRouteConfig {
  static const basePath = 'ai-providers';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return AiProvidersRoute();
  }
}

/// The third-party AI APIs the relay may ask.
class AiProvidersRoute extends AppRoute {
  AiProvidersRoute();

  @override
  String toPath() =>
      Uri(path: '/${AiProvidersRouteConfig.basePath}').toString();

  @override
  Widget toScreen({Object? extra}) {
    return AdminPage(
      section: NavigationSectionEnum.aiProviders,
      controller: AdminController(
        AppDependencies.get(),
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
