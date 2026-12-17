import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../../../domain/dashboard_failures.dart';
import '../../admin/admin_route.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';
import '../components/confirm_remove_dialog.dart';
import '../components/host_editor_failure_component.dart';
import '../components/host_editor_loading_component.dart';
import '../components/host_form_component.dart';
import '../controllers/host_editor_controller.dart';
import '../controllers/host_editor_store.dart';

/// Adds or changes a PC that lends its GPU.
class HostEditorPage extends StatefulWidget {
  const HostEditorPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final HostEditorController controller;

  final NavigationController navigationController;

  @override
  State<HostEditorPage> createState() => _HostEditorPageState();
}

class _HostEditorPageState extends State<HostEditorPage> {
  HostEditorController get controller => widget.controller;

  HostEditorStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      widget.navigationController.init();
      controller.init();
    });
  }

  void openInfrastructure() {
    context.goToRoute(InfrastructureRoute());
  }

  Future<void> saveAndClose() async {
    final isSaved = await controller.save();

    if (isSaved == false) {
      return;
    }

    if (mounted) {
      openInfrastructure();
    }
  }

  Future<void> removeAndClose(String hostId) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmRemoveDialog(
          name: hostId,
          body: context.l10n.the_relay_stops_accepting_it_within_a_minute,
        );
      },
    );

    if (isConfirmed != true) {
      return;
    }

    final isRemoved = await controller.delete();

    if (isRemoved && mounted) {
      openInfrastructure();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigation = widget.navigationController.store;

    return ListenableBuilder(
      listenable: Listenable.merge([store, navigation]),
      builder: (context, child) {
        final currentState = store.state;
        final editedId = controller.hostId;

        return NavigationFrameComponent(
          section: NavigationSectionEnum.infrastructure,
          isAdmin: navigation.isAdmin,
          title: l10n.edit_x(editedId),
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          onBack: openInfrastructure,
          actions: [
            if (currentState is HostEditorStoreSuccessState) ...[
              BarActionButton(
                icon: Icons.delete_outline,
                label: l10n.remove,
                onPressed: () => removeAndClose(editedId),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8, end: 16),
                child: BarActionButton(
                  icon: Icons.check,
                  label: l10n.save,
                  onPressed: saveAndClose,
                  isPrimary: true,
                ),
              ),
            ],
          ],
          body: switch (currentState) {
            HostEditorStoreInitialState() => const Offstage(),
            HostEditorStoreLoadingState() => const HostEditorLoadingComponent(),
            HostEditorStoreSuccessState(
              :final form,
              :final users,
              :final relays,
            ) =>
              HostFormComponent(
                form: form,
                users: users,
                relays: relays,
                onOwnerChanged: controller.setOwner,
                onRelayChanged: controller.setRelay,
                onSharedChanged: controller.setShared,
                onEnabledChanged: controller.setEnabled,
              ),
            HostEditorStoreFailureState(:final failure) =>
              HostEditorFailureComponent(
                isNotAdmin: failure is NotAdminFailure,
                isUnknownAiHost: failure is InvalidRouteParamsFailure,
                onRetry: controller.init,
              ),
          },
        );
      },
    );
  }
}
