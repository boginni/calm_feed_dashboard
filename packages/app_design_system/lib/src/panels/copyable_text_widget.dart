import 'package:flutter/material.dart';

/// A value in a table, with a small button that copies it.
class CopyableTextWidget extends StatelessWidget {
  const CopyableTextWidget({
    super.key,
    required this.text,
    required this.copyTooltip,
    required this.onCopy,
  });

  final String text;

  final String copyTooltip;

  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: [
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis)),
        IconButton(
          tooltip: copyTooltip,
          visualDensity: VisualDensity.compact,
          iconSize: 16,
          icon: const Icon(Icons.copy_outlined),
          onPressed: onCopy,
        ),
      ],
    );
  }
}
