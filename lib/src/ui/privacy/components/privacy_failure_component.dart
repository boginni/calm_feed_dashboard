import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

class PrivacyFailureComponent extends StatelessWidget {
  const PrivacyFailureComponent({
    super.key,
    required this.isSignedOut,
    required this.onRetry,
    required this.onSignIn,
  });

  final bool isSignedOut;

  final VoidCallback onRetry;

  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isSignedOut
                  ? l10n.sign_in_to_see_your_privacy_choices
                  : l10n.could_not_load_your_privacy_choices,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: isSignedOut ? onSignIn : onRetry,
              child: Text(isSignedOut ? l10n.sign_in : l10n.try_again),
            ),
          ],
        ),
      ),
    );
  }
}
