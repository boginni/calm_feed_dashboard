import 'package:app_design_system/app_design_system.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import '../controllers/provider_editor_tab_enum.dart';
import '../controllers/provider_form_error_enum.dart';
import '../controllers/provider_form_store.dart';
import 'provider_connection_component.dart';
import 'provider_general_component.dart';
import 'provider_limits_component.dart';
import 'provider_privacy_component.dart';
import 'provider_tabs_bar.dart';

/// The API's form, a tab at a time.
class ProviderEditorSuccessComponent extends StatelessWidget {
  const ProviderEditorSuccessComponent({
    super.key,
    required this.form,
    required this.relays,
    required this.onTabSelected,
    required this.onEnabledChanged,
    required this.onFreeChanged,
    required this.onTestChanged,
    required this.onRelayChanged,
    required this.onTrainsOnDataChanged,
  });

  final ProviderFormStore form;

  final List<RelayServerEntity> relays;

  final ValueChanged<ProviderEditorTabEnum> onTabSelected;

  final ValueChanged<bool> onEnabledChanged;

  final ValueChanged<bool> onFreeChanged;

  final ValueChanged<bool> onTestChanged;

  final ValueChanged<String> onRelayChanged;

  final ValueChanged<bool?> onTrainsOnDataChanged;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: form,
      builder: (context, child) {
        final isEditable = !form.isSaving;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProviderTabsBar(
              selectedTab: form.selectedTab,
              onSelected: onTabSelected,
            ),
            const Divider(height: 1),
            Expanded(
              child: FormBodyWidget(
                isSaving: form.isSaving,
                child: switch (form.selectedTab) {
                  ProviderEditorTabEnum.general => ProviderGeneralComponent(
                    store: form,
                    relays: relays,
                    isEditable: isEditable,
                    onEnabledChanged: onEnabledChanged,
                    onFreeChanged: onFreeChanged,
                    onTestChanged: onTestChanged,
                    onRelayChanged: onRelayChanged,
                  ),
                  ProviderEditorTabEnum.connection =>
                    ProviderConnectionComponent(
                      store: form,
                      isEditable: isEditable,
                    ),
                  ProviderEditorTabEnum.limits => ProviderLimitsComponent(
                    store: form,
                    isEditable: isEditable,
                  ),
                  ProviderEditorTabEnum.privacy => ProviderPrivacyComponent(
                    store: form,
                    isEditable: isEditable,
                    isUrlInvalid:
                        form.error == ProviderFormErrorEnum.invalidPrivacyUrl,
                    onTrainsOnDataChanged: onTrainsOnDataChanged,
                  ),
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
