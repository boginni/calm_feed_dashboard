import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

/// Asks before removing something; pops true to remove.
class ConfirmRemoveDialog extends StatelessWidget {
  const ConfirmRemoveDialog({
    super.key,
    required this.name,
    required this.body,
  });

  final String name;

  final String body;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigator = Navigator.of(context);

    return AlertDialog(
      title: Text(l10n.remove_x(name)),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => navigator.pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => navigator.pop(true),
          child: Text(l10n.remove),
        ),
      ],
    );
  }
}
