import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import '../navigation/controllers/navigation_controller.dart';
import 'controllers/relay_editor_controller.dart';
import 'pages/relay_editor_page.dart';

/// A new relay server: `/infrastructure/relays/new`.
class NewRelayRouteConfig extends AppRouteConfig {
  static const basePath = 'infrastructure/relays/new';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return RelayEditorRoute();
  }
}

/// A relay server to change: `/infrastructure/relays/edit?id=vps`.
class RelayEditorRouteConfig extends AppRouteConfig {
  static const basePath = 'infrastructure/relays/edit';

  @override
  final fullPath = '/$basePath';

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return (params['id'] ?? '').isNotEmpty;
  }

  /// A missing id becomes an empty one, which names no relay.
  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return RelayEditorRoute(relayId: params['id'] ?? '');
  }
}

class RelayEditorRoute extends AppRoute {
  RelayEditorRoute({this.relayId});

  /// Null to add a relay server.
  final String? relayId;

  @override
  String toPath() {
    final editedId = relayId;

    if (editedId == null) {
      return '/${NewRelayRouteConfig.basePath}';
    }

    return Uri(
      path: '/${RelayEditorRouteConfig.basePath}',
      queryParameters: {'id': editedId},
    ).toString();
  }

  @override
  Widget toScreen({Object? extra}) {
    return RelayEditorPage(
      controller: RelayEditorController(
        AppDependencies.get(),
        store: AppDependencies.get(),
        relayId: relayId,
      ),
      navigationController: NavigationController(
        AppDependencies.get(),
        AppDependencies.get(),
        store: AppDependencies.get(),
      ),
    );
  }
}
