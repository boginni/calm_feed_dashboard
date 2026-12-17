import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dashboard_failures.dart';
import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/usage_settings_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import '../components/admin_failure_component.dart';
import '../components/admin_loading_component.dart';
import '../components/admin_success_component.dart';
import '../components/confirm_remove_dialog.dart';
import '../components/user_access_dialog.dart';
import '../controllers/admin_controller.dart';
import '../controllers/admin_store.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../../host_editor/host_editor_route.dart';
import '../../provider_editor/provider_editor_route.dart';
import '../../relay_editor/relay_editor_route.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({
    super.key,
    required this.section,
    required this.controller,
    required this.navigationController,
  });

  /// Admin or AI hosts: the same data, different cards.
  final NavigationSectionEnum section;

  final AdminController controller;

  final NavigationController navigationController;

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  AdminController get controller => widget.controller;

  AdminStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      widget.navigationController.init();
      controller.init();
    });
  }

  Future<void> openUserAccess(UserProfileEntity user) {
    controller.editAccess(user);

    return showAccess();
  }

  Future<void> openUsageSettings(UsageSettingsEntity settings) {
    controller.editUsageSettings(settings);

    return showAccess();
  }

  /// The access dialog, for one user or for everyone, as the controller just set it up.
  Future<void> showAccess() async {
    final access = store.editedAccess;

    if (access == null) {
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (context) {
        return UserAccessDialog(
          store: access,
          onSourceChanged: controller.setSourceAllowed,
          onCustomUsageChanged: controller.setCustomUsage,
          onSave: () async {
            final navigator = Navigator.of(context);

            if (await controller.saveAccess()) {
              navigator.pop();
            }
          },
        );
      },
    );
    controller.closeAccess();
  }

  Future<bool> confirmRemove(String name, String body) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmRemoveDialog(name: name, body: body);
      },
    );

    return isConfirmed ?? false;
  }

  Future<void> copy(String text) async {
    final messenger = ScaffoldMessenger.of(context);
    final copiedText = context.l10n.copied;

    if (await controller.copyText(text)) {
      messenger.showSnackBar(SnackBar(content: Text(copiedText)));
    }
  }

  Future<void> removeProvider(ProviderConfigEntity provider) async {
    if (await confirmRemove(provider.id, context.l10n.remove_api_body)) {
      await controller.deleteProvider(provider.id);
    }
  }

  Future<void> removeHost(HostEntity host) async {
    final name = host.name.isEmpty ? host.id : host.name;

    if (await confirmRemove(
      name,
      context.l10n.the_relay_stops_accepting_it_within_a_minute,
    )) {
      await controller.deleteHost(host.id);
    }
  }

  Future<void> removeRelay(RelayServerEntity relay) async {
    final name = relay.name.isEmpty ? relay.id : relay.name;

    if (await confirmRemove(name, context.l10n.remove_relay_body)) {
      await controller.deleteRelay(relay.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigation = widget.navigationController.store;

    return ListenableBuilder(
      listenable: Listenable.merge([store, navigation]),
      builder: (context, child) {
        return NavigationFrameComponent(
          section: widget.section,
          isAdmin: navigation.isAdmin,
          title: switch (widget.section) {
            NavigationSectionEnum.infrastructure => l10n.infrastructure,
            NavigationSectionEnum.aiProviders => l10n.third_party_ai,
            _ => l10n.admin_overview,
          },
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          actions: [
            IconButton(
              tooltip: l10n.refresh,
              icon: const Icon(Icons.refresh),
              onPressed: controller.refresh,
            ),
          ],
          body: switch (store.state) {
            AdminStoreInitialState() => const Offstage(),
            AdminStoreLoadingState() => const AdminLoadingComponent(),
            AdminStoreSuccessState(:final dashboard) => AdminSuccessComponent(
              section: widget.section,
              dashboard: dashboard,
              now: DateTime.now(),
              onEditUser: openUserAccess,
              onEditUsageSettings: () =>
                  openUsageSettings(dashboard.usageSettings),
              onAddProvider: () => context.goToRoute(ProviderEditorRoute()),
              onEditProvider: (provider) => context.goToRoute(
                ProviderEditorRoute(providerId: provider.id),
              ),
              onRemoveProvider: removeProvider,
              onProviderEnabledChanged: controller.setProviderEnabled,
              onEditHost: (host) =>
                  context.goToRoute(HostEditorRoute(hostId: host.id)),
              onRemoveHost: removeHost,
              onHostEnabledChanged: controller.setHostEnabled,
              onAddRelay: () => context.goToRoute(RelayEditorRoute()),
              onEditRelay: (relay) =>
                  context.goToRoute(RelayEditorRoute(relayId: relay.id)),
              onRemoveRelay: removeRelay,
              onPointUsersToRelay: controller.pointUsersTo,
              onCopy: copy,
            ),
            AdminStoreFailureState(:final failure) => AdminFailureComponent(
              isNotAdmin: failure is NotAdminFailure,
              onRetry: controller.init,
            ),
          },
        );
      },
    );
  }
}
