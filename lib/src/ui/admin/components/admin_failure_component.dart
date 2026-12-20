import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

class AdminFailureComponent extends StatelessWidget {
  const AdminFailureComponent({
    super.key,
    required this.isNotAdmin,
    required this.onRetry,
  });

  final bool isNotAdmin;

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canRetry = !isNotAdmin;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isNotAdmin
                  ? l10n.this_page_is_for_admins
                  : l10n.could_not_load_the_admin_dashboard,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (canRetry) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onRetry, child: Text(l10n.try_again)),
            ],
          ],
        ),
      ),
    );
  }
}
