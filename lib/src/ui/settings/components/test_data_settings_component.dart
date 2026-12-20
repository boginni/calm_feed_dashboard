import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../controllers/test_data_action_enum.dart';
import '../controllers/test_data_store.dart';

/// Clears usage for testing; filling it with fake data is a script (tools/demo_data.py).
class TestDataSettingsComponent extends StatelessWidget {
  const TestDataSettingsComponent({
    super.key,
    required this.store,
    required this.onClear,
  });

  final TestDataStore store;

  final ValueChanged<TestDataActionEnum> onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: store,
      builder: (context, child) {
        final isRunning = store.runningAction != null;
        final clearedAction = store.clearedAction;
        final statusText = store.hasFailed
            ? l10n.could_not_clear_the_usage
            : switch (clearedAction) {
                TestDataActionEnum.myUsage => l10n.your_usage_was_cleared,
                TestDataActionEnum.everyonesUsage =>
                  l10n.everyones_usage_was_cleared,
                null => l10n.fill_usage_with_the_demo_data_script,
              };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final action in TestDataActionEnum.values)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(switch (action) {
                  TestDataActionEnum.myUsage => l10n.clear_your_usage,
                  TestDataActionEnum.everyonesUsage =>
                    l10n.clear_everyones_usage,
                }),
                subtitle: Text(switch (action) {
                  TestDataActionEnum.myUsage => l10n.clear_your_usage_help,
                  TestDataActionEnum.everyonesUsage =>
                    l10n.clear_everyones_usage_help,
                }),
                trailing: OutlinedButton(
                  onPressed: isRunning ? null : () => onClear(action),
                  child: store.runningAction == action
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.clear),
                ),
              ),

            const SizedBox(height: 8),
            Text(
              statusText,
              style: TextStyle(
                color: store.hasFailed ? scheme.error : scheme.onSurfaceVariant,
              ),
            ),
          ],
        );
      },
    );
  }
}
