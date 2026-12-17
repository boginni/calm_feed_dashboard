import 'package:flutter/material.dart';

import 'theme_registry_widget.dart';

class InverseBrightnessWidget extends StatelessWidget {
  const InverseBrightnessWidget({
    super.key,
    this.reverseBrightness = true,
    required this.builder,
  });

  final bool reverseBrightness;
  final Widget Function(BuildContext context, ThemeData theme) builder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentBrightness = theme.brightness;

    final isLight = currentBrightness == Brightness.light;
    final invertedBrightness = isLight ? Brightness.dark : Brightness.light;

    final invertedTheme = reverseBrightness
        ? ThemeRegistryWidget.themeOf(context, invertedBrightness)
        : theme;

    return Theme(
      data: invertedTheme,
      child: Builder(
        builder: (context) {
          return builder(
            context,
            invertedTheme,
          );
        },
      ),
    );
  }
}
