import 'package:flutter/material.dart';

class ThemeRegistryWidget extends InheritedWidget {
  final ThemeData lightTheme;
  final ThemeData darkTheme;

  const ThemeRegistryWidget({
    super.key,
    required this.lightTheme,
    required this.darkTheme,
    required super.child,
  });

  /// The app's theme of that brightness, from the nearest registry.
  static ThemeData themeOf(BuildContext context, Brightness brightness) {
    final registry = context
        .dependOnInheritedWidgetOfExactType<ThemeRegistryWidget>();

    assert(
      registry != null,
      'No ThemeRegistryWidget found in context. Wrap your app in one.',
    );

    return switch (brightness) {
      Brightness.light => registry!.lightTheme,
      Brightness.dark => registry!.darkTheme,
    };
  }

  @override
  bool updateShouldNotify(ThemeRegistryWidget oldWidget) {
    return lightTheme != oldWidget.lightTheme ||
        darkTheme != oldWidget.darkTheme;
  }
}
