import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/provider_editor_controller.dart';
import 'pages/provider_editor_page.dart';

/// A new API: `/ai-providers/new`.
class NewProviderRouteConfig extends AppRouteConfig {
  static const basePath = 'ai-providers/new';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return ProviderEditorRoute();
  }
}

/// An API to change: `/ai-providers/edit?id=groq`.
class ProviderEditorRouteConfig extends AppRouteConfig {
  static const basePath = 'ai-providers/edit';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return (params['id'] ?? '').isNotEmpty;
  }

  /// A missing id becomes an empty one, which names no API.
  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return ProviderEditorRoute(providerId: params['id'] ?? '');
  }
}

class ProviderEditorRoute extends AppRoute {
  ProviderEditorRoute({this.providerId});

  /// Null to add an API.
  final String? providerId;

  @override
  String toPath() {
    final editedId = providerId;

    if (editedId == null) {
      return '/${NewProviderRouteConfig.basePath}';
    }

    return Uri(
      path: '/${ProviderEditorRouteConfig.basePath}',
      queryParameters: {'id': editedId},
    ).toString();
  }

  @override
  Widget toScreen({Object? extra}) {
    return ProviderEditorPage(
      controller: ProviderEditorController(
        AppDependencies.get(),
        store: AppDependencies.get(),
        providerId: providerId,
      ),
      navigationController: NavigationController(
        AppDependencies.get(),
        AppDependencies.get(),
        store: AppDependencies.get(),
      ),
    );
  }
}
