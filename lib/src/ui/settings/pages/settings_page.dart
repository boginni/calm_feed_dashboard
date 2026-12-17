import 'package:app_l10n/app_l10n.dart';
import 'package:custom_go_router/custom_go_router.dart';
import 'package:feature_auth/feature_auth.dart';
import 'package:feature_auth_settings/feature_auth_settings.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter/material.dart';

import '../../auth/app_account_settings_texts.dart';
import '../../auth/routes/sign_up_route.dart';
import '../components/appearance_settings_component.dart';
import '../components/confirm_clear_dialog.dart';
import '../components/settings_failure_component.dart';
import '../components/test_data_settings_component.dart';
import '../controllers/settings_controller.dart';
import '../controllers/test_data_action_enum.dart';
import '../controllers/test_data_controller.dart';
import '../../navigation/components/navigation_frame_component.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../navigation/navigation_section_enum.dart';
import '../../navigation/navigation_section_navigator.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.section,
    required this.controller,
    required this.authSettings,
    required this.testDataController,
    required this.navigationController,
  });

  /// Account, Appearance or Test data.
  final NavigationSectionEnum section;

  final SettingsController controller;
  final AuthViewSettings authSettings;

  /// Clears usage; its section shows only to admins.
  final TestDataController testDataController;

  final NavigationController navigationController;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  SettingsController get controller => widget.controller;

  Settings get settings => controller.settings;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.navigationController.init();
      controller.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final navigation = widget.navigationController.store;

    return ListenableBuilder(
      listenable: navigation,
      builder: (context, child) {
        final sectionContent = switch (widget.section) {
          NavigationSectionEnum.appearance => AppearanceSettingsComponent(
            themeMode: settings.get(AppearanceSettings.themeMode),
            language: settings.get(AppearanceSettings.language),
            onThemeModeChanged: controller.setThemeMode,
            onLanguageChanged: controller.setLanguage,
          ),
          NavigationSectionEnum.testData when navigation.isAdmin =>
            TestDataSettingsComponent(
              store: widget.testDataController.store,
              onClear: confirmClear,
            ),
          _ => AccountSettingsView(
            controller: controller.accountController,
            authSettings: widget.authSettings,
            texts: getAppAccountSettingsTexts(context),
            onUpgradeGuest: () =>
                context.pushRoute(SignUpRoute(isUpgradingGuest: true)),
          ),
        };

        return NavigationFrameComponent(
          section: widget.section,
          isAdmin: navigation.isAdmin,
          title: switch (widget.section) {
            NavigationSectionEnum.appearance => context.l10n.appearance,
            NavigationSectionEnum.testData => context.l10n.test_data,
            _ => context.l10n.account,
          },
          onSelect: (section) =>
              const NavigationSectionNavigator().open(context, section),
          body: StreamBuilder(
            stream: settings.changes,
            builder: (context, snapshot) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (settings.failure != null)
                    const SettingsFailureComponent(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: sectionContent,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Future<void> confirmClear(TestDataActionEnum action) async {
    final l10n = context.l10n;
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return ConfirmClearDialog(
          title: switch (action) {
            TestDataActionEnum.myUsage => l10n.clear_your_usage,
            TestDataActionEnum.everyonesUsage => l10n.clear_everyones_usage,
          },
          body: switch (action) {
            TestDataActionEnum.myUsage => l10n.clear_your_usage_help,
            TestDataActionEnum.everyonesUsage =>
              l10n.clear_everyones_usage_help,
          },
        );
      },
    );

    if (isConfirmed ?? false) {
      await widget.testDataController.clear(action);
    }
  }
}
