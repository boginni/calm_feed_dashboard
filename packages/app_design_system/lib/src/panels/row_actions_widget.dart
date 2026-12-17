import 'package:flutter/material.dart';

/// A table row's edit and remove buttons.
class RowActionsWidget extends StatelessWidget {
  const RowActionsWidget({
    super.key,
    required this.editTooltip,
    required this.removeTooltip,
    required this.onEdit,
    required this.onRemove,
  });

  final String editTooltip;

  final String removeTooltip;

  final VoidCallback onEdit;

  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: editTooltip,
          icon: const Icon(Icons.edit_outlined, size: 20),
          onPressed: onEdit,
        ),
        IconButton(
          tooltip: removeTooltip,
          icon: const Icon(Icons.delete_outline, size: 20),
          onPressed: onRemove,
        ),
      ],
    );
  }
}
