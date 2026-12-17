import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

/// Why the relay server can't be edited: the page is for admins, the relay doesn't exist, or it didn't load.
class RelayEditorFailureComponent extends StatelessWidget {
  const RelayEditorFailureComponent({
    super.key,
    required this.isNotAdmin,
    required this.isUnknownRelay,
    required this.onRetry,
  });

  final bool isNotAdmin;

  final bool isUnknownRelay;

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canRetry = !isNotAdmin && !isUnknownRelay;
    final message = switch (null) {
      _ when isNotAdmin => l10n.this_page_is_for_admins,
      _ when isUnknownRelay => l10n.this_relay_does_not_exist,
      _ => l10n.could_not_load_the_admin_dashboard,
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(
              message,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (canRetry)
              FilledButton(onPressed: onRetry, child: Text(l10n.try_again)),
          ],
        ),
      ),
    );
  }
}
