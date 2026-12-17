import 'package:flutter/material.dart';

/// Gives the buttons inside it a compact size, for a panel's title row.
class CompactButtonsWidget extends StatelessWidget {
  const CompactButtonsWidget({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const padding = EdgeInsets.symmetric(horizontal: 16);

    return Theme(
      data: theme.copyWith(
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: padding,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: padding,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: padding,
          ),
        ),
      ),
      child: child,
    );
  }
}
