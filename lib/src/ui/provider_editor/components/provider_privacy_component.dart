import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../controllers/provider_form_store.dart';

/// What users are told about an API before agreeing to send it titles, in the API editor.
class ProviderPrivacyComponent extends StatelessWidget {
  const ProviderPrivacyComponent({
    super.key,
    required this.store,
    required this.isEditable,
    required this.isUrlInvalid,
    required this.onTrainsOnDataChanged,
  });

  final ProviderFormStore store;

  final bool isEditable;

  final bool isUrlInvalid;

  final ValueChanged<bool?> onTrainsOnDataChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(
          l10n.what_users_are_told,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        Text(
          l10n.changing_these_asks_everyone_again,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        TextField(
          controller: store.companyController,
          enabled: isEditable,
          decoration: InputDecoration(
            labelText: l10n.company,
            hintText: 'Groq',
          ),
        ),
        TextField(
          controller: store.privacyUrlController,
          enabled: isEditable,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: l10n.privacy_policy_link,
            hintText: 'https://groq.com/privacy-policy',
            errorText: isUrlInvalid ? l10n.error_invalid_privacy_link : null,
          ),
        ),
        DropdownButtonFormField<bool?>(
          initialValue: store.trainsOnData,
          onChanged: isEditable ? onTrainsOnDataChanged : null,
          decoration: InputDecoration(labelText: l10n.trains_on_your_data),
          items: [
            DropdownMenuItem(child: Text(l10n.not_stated)),
            DropdownMenuItem(value: false, child: Text(l10n.no_answer)),
            DropdownMenuItem(value: true, child: Text(l10n.yes_answer)),
          ],
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: TextField(
                controller: store.retentionController,
                enabled: isEditable,
                decoration: InputDecoration(
                  labelText: l10n.keeps_requests,
                  hintText: l10n.keeps_requests_hint,
                ),
              ),
            ),
            Expanded(
              child: TextField(
                controller: store.regionController,
                enabled: isEditable,
                decoration: InputDecoration(
                  labelText: l10n.region,
                  hintText: l10n.region_hint,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
