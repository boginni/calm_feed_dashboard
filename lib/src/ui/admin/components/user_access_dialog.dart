import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../domain/dto/entities/audit_source_enum.dart';
import '../controllers/user_access_store.dart';

/// What a user may use: the sources and the monthly limit.
class UserAccessDialog extends StatelessWidget {
  const UserAccessDialog({
    super.key,
    required this.store,
    required this.onSourceChanged,
    required this.onCustomUsageChanged,
    required this.onSave,
  });

  final UserAccessStore store;

  final void Function(AuditSourceEnum source, bool isAllowed) onSourceChanged;

  final ValueChanged<bool> onCustomUsageChanged;

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListenableBuilder(
      listenable: store,
      builder: (context, child) {
        final hasCustomUsage = store.hasCustomUsage;

        return AlertDialog(
          title: Text(
            store.isForEveryone ? l10n.usage_for_everyone : store.email,
          ),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasCustomUsage != null)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: hasCustomUsage,
                    onChanged: store.isSaving ? null : onCustomUsageChanged,
                    title: Text(l10n.own_settings),
                    subtitle: Text(l10n.off_uses_the_settings_for_everyone),
                  ),

                for (final source in AuditSourceEnum.values)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: store.allowedSources.contains(source),
                    onChanged: !store.canEditUsage
                        ? null
                        : (isAllowed) =>
                              onSourceChanged(source, isAllowed ?? false),
                    title: Text(switch (source) {
                      AuditSourceEnum.host => l10n.an_ai_host,
                      AuditSourceEnum.free => l10n.free_apis,
                      AuditSourceEnum.paid => l10n.paid_api,
                    }),
                  ),

                const SizedBox(height: 12),
                TextField(
                  controller: store.limitController,
                  enabled: store.canEditUsage,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.items_a_month,
                    helperText: l10n.empty_is_no_limit,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: store.isSaving ? null : Navigator.of(context).pop,
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: store.isSaving ? null : onSave,
              child: Text(l10n.save),
            ),
          ],
        );
      },
    );
  }
}
