import 'package:flutter/material.dart';

/// One part of a stacked bar; the topmost part has rounded corners.
class StackedBarSegmentWidget extends StatelessWidget {
  const StackedBarSegmentWidget({
    super.key,
    required this.height,
    required this.color,
    this.isTop = false,
  });

  final double height;

  final Color color;

  final bool isTop;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: isTop
            ? const BorderRadius.vertical(top: Radius.circular(3))
            : null,
      ),
    );
  }
}
