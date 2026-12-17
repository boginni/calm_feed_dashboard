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
import '../components/provider_editor_failure_component.dart';
import '../components/provider_editor_loading_component.dart';
import '../components/provider_editor_success_component.dart';
import '../controllers/provider_editor_controller.dart';
import '../controllers/provider_editor_store.dart';

/// Adds or changes an LLM API, a tab at a time.
class ProviderEditorPage extends StatefulWidget {
  const ProviderEditorPage({
    super.key,
    required this.controller,
    required this.navigationController,
  });

  final ProviderEditorController controller;

  final NavigationController navigationController;

  @override
  State<ProviderEditorPage> createState() => _ProviderEditorPageState();
}

class _ProviderEditorPageState extends State<ProviderEditorPage> {
  ProviderEditorController get controller => widget.controller;

  ProviderEditorStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      widget.navigationController.init();
      controller.init();
    });
  }

  void openApiList() {
    context.goToRoute(AiProvidersRoute());
  }

  Future<void> saveAndClose() async {
    final isSaved = await controller.save();

    if (isSaved && mounted) {
      openApiList();
    }
  }

  Future<void> removeAndClose(String providerId) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmRemoveDialog(
          name: providerId,
          body: context.l10n.remove_api_body,
        );
      },
    );

    if (isConfirmed != true) {
      return;
    }

    final isRemoved = await controller.delete();

    if (isRemoved && mounted) {
      openApiList();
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
        final editedId = controller.providerId;

        return NavigationFrameComponent(
          section: NavigationSectionEnum.aiProviders,
          isAdmin: navigation.isAdmin,
          title: editedId == null ? l10n.add_api : l10n.edit_x(editedId),
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          onBack: openApiList,
          actions: [
            if (currentState is ProviderEditorStoreSuccessState) ...[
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
            ProviderEditorStoreInitialState() => const Offstage(),
            ProviderEditorStoreLoadingState() =>
              const ProviderEditorLoadingComponent(),
            ProviderEditorStoreSuccessState(:final form, :final relays) =>
              ProviderEditorSuccessComponent(
                form: form,
                relays: relays,
                onTabSelected: controller.selectTab,
                onEnabledChanged: controller.setEnabled,
                onFreeChanged: controller.setFree,
                onTestChanged: controller.setTest,
                onRelayChanged: controller.setRelay,
                onTrainsOnDataChanged: controller.setTrainsOnData,
              ),
            ProviderEditorStoreFailureState(:final failure) =>
              ProviderEditorFailureComponent(
                isNotAdmin: failure is NotAdminFailure,
                isUnknownApi: failure is InvalidRouteParamsFailure,
                onRetry: controller.init,
              ),
          },
        );
      },
    );
  }
}
