import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/host_editor_controller.dart';
import 'pages/host_editor_page.dart';

/// An AI host to change: `/infrastructure/ai-hosts/edit?id=ai-1a2b3c4d`. AI hosts are added from the extension.
class HostEditorRouteConfig extends AppRouteConfig {
  static const basePath = 'infrastructure/ai-hosts/edit';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return (params['id'] ?? '').isNotEmpty;
  }

  /// A missing id becomes an empty one, which names no AI host.
  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return HostEditorRoute(hostId: params['id'] ?? '');
  }
}

class HostEditorRoute extends AppRoute {
  HostEditorRoute({required this.hostId});

  final String hostId;

  @override
  String toPath() {
    return Uri(
      path: '/${HostEditorRouteConfig.basePath}',
      queryParameters: {'id': hostId},
    ).toString();
  }

  @override
  Widget toScreen({Object? extra}) {
    return HostEditorPage(
      controller: HostEditorController(
        AppDependencies.get(),
        store: AppDependencies.get(),
        hostId: hostId,
      ),
      navigationController: NavigationController(
        AppDependencies.get(),
        AppDependencies.get(),
        store: AppDependencies.get(),
      ),
    );
  }
}
