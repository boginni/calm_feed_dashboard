import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

/// Asks before deleting usage; pops true to clear.
class ConfirmClearDialog extends StatelessWidget {
  const ConfirmClearDialog({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;

  final String body;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigator = Navigator.of(context);

    return AlertDialog(
      title: Text(title),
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
          child: Text(l10n.clear),
        ),
      ],
    );
  }
}
