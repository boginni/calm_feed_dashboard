import 'package:flutter/material.dart';

/// A small coloured dot with a word, for a row's state: online, offline, failing.
class StatusDotWidget extends StatelessWidget {
  const StatusDotWidget({
    super.key,
    required this.label,
    required this.color,
  });

  final String label;

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: const SizedBox.square(dimension: 8),
        ),
        Text(label),
      ],
    );
  }
}
