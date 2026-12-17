import 'dart:ui' show AppExitResponse;

import 'package:flutter/material.dart';
import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';

import 'controllers/app_controller.dart';
import 'extensions/theme_data_extensions.dart';
import 'extensions/appearance_settings_extensions.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({
    super.key,
    required this.controller,
  });

  final AppController controller;

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  late final AppLifecycleListener lifecycle;

  @override
  void initState() {
    super.initState();
    lifecycle = AppLifecycleListener(
      onHide: widget.controller.saveSettings,
      onExitRequested: onExitRequested,
    );
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        init();
      },
    );
  }

  void init() {}

  Future<AppExitResponse> onExitRequested() async {
    await widget.controller.saveSettings();

    return AppExitResponse.exit;
  }

  @override
  void dispose() {
    lifecycle.dispose();
    super.dispose();
  }

  /// Material's own colour scheme, not one generated from a seed.
  ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
  ).withAppTheme();

  ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
  ).withAppTheme();

  @override
  Widget build(BuildContext context) {
    final settings = widget.controller.settings;

    return StreamBuilder(
      stream: settings.changes,
      builder: (context, snapshot) {
        return MaterialApp.router(
          title: 'Calm Feed',
          locale: settings.locale,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: settings.themeMode,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: widget.controller.appRoutes.routes,
          builder: (context, child) {
            return ThemeRegistryWidget(
              lightTheme: lightTheme,
              darkTheme: darkTheme,
              child: child ?? const Offstage(),
            );
          },
        );
      },
    );
  }
}
