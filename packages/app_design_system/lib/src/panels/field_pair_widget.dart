import 'package:flutter/material.dart';

/// Two fields side by side, or one above the other on narrow windows.
class FieldPairWidget extends StatelessWidget {
  const FieldPairWidget({
    super.key,
    required this.first,
    required this.second,
    this.narrowWidth = 520,
  });

  final Widget first;

  final Widget second;

  final double narrowWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < narrowWidth;

        if (isNarrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [first, second],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Expanded(child: first),
            Expanded(child: second),
          ],
        );
      },
    );
  }
}
