import 'package:flutter/material.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:calm_feed_dashboard/src/ui/app/extensions/theme_data_extensions.dart';

class MaterialAppTesting extends StatefulWidget {
  const MaterialAppTesting({
    super.key,
    required this.builder,
    this.themeMode = ThemeMode.light,
  });

  final WidgetBuilder builder;

  final ThemeMode themeMode;

  @override
  State<MaterialAppTesting> createState() => _MaterialAppTestingState();
}

class _MaterialAppTestingState extends State<MaterialAppTesting> {
  ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
  ).withAppTheme(shouldUseCustomFont: false);

  ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
  ).withAppTheme(shouldUseCustomFont: false);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: widget.themeMode,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Builder(builder: widget.builder),
      ),
    );
  }
}
