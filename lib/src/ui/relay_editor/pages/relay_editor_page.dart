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
import '../components/relay_editor_failure_component.dart';
import '../components/relay_editor_loading_component.dart';
import '../components/relay_form_component.dart';
import '../controllers/relay_editor_controller.dart';
import '../controllers/relay_editor_store.dart';

/// Adds a relay server, or changes its name and address.
class RelayEditorPage extends StatefulWidget {
  const RelayEditorPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final RelayEditorController controller;

  final NavigationController navigationController;

  @override
  State<RelayEditorPage> createState() => _RelayEditorPageState();
}

class _RelayEditorPageState extends State<RelayEditorPage> {
  RelayEditorController get controller => widget.controller;

  RelayEditorStore get store => controller.store;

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

    if (isSaved && mounted) {
      openInfrastructure();
    }
  }

  Future<void> removeAndClose(String relayId) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmRemoveDialog(
          name: relayId,
          body: context.l10n.remove_relay_body,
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
        final editedId = controller.relayId;

        return NavigationFrameComponent(
          section: NavigationSectionEnum.infrastructure,
          isAdmin: navigation.isAdmin,
          title: editedId == null
              ? l10n.add_relay_server
              : l10n.edit_x(editedId),
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          onBack: openInfrastructure,
          actions: [
            if (currentState is RelayEditorStoreSuccessState) ...[
              if (editedId != null)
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
            RelayEditorStoreInitialState() => const Offstage(),
            RelayEditorStoreLoadingState() =>
              const RelayEditorLoadingComponent(),
            RelayEditorStoreSuccessState(:final form) => RelayFormComponent(
              form: form,
            ),
            RelayEditorStoreFailureState(:final failure) =>
              RelayEditorFailureComponent(
                isNotAdmin: failure is NotAdminFailure,
                isUnknownRelay: failure is InvalidRouteParamsFailure,
                onRetry: controller.init,
              ),
          },
        );
      },
    );
  }
}
