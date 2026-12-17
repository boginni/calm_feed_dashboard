import 'package:flutter/material.dart';

/// An app bar action with its label on wide windows, and its icon alone, labelled on hover, on phones.
class BarActionButton extends StatelessWidget {
  const BarActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
    this.phoneWidth = 600,
  });

  final IconData icon;

  final String label;

  final VoidCallback onPressed;

  /// Filled, for the page's main action.
  final bool isPrimary;

  final double phoneWidth;

  @override
  Widget build(BuildContext context) {
    final isPhone = MediaQuery.sizeOf(context).width < phoneWidth;

    if (isPhone && isPrimary) {
      return IconButton.filled(
        tooltip: label,
        icon: Icon(icon),
        onPressed: onPressed,
      );
    }

    if (isPhone) {
      return IconButton(tooltip: label, icon: Icon(icon), onPressed: onPressed);
    }

    if (isPrimary) {
      return FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      );
    }

    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}
