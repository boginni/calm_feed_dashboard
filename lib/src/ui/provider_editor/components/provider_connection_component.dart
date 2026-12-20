import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../controllers/provider_form_error_enum.dart';
import '../controllers/provider_form_store.dart';

/// Where an API is, its model, its write-only key and the extra fields sent with every request.
class ProviderConnectionComponent extends StatelessWidget {
  const ProviderConnectionComponent({
    super.key,
    required this.store,
    required this.isEditable,
  });

  final ProviderFormStore store;

  final bool isEditable;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = store.error;
    final doesCallRealApi = !store.isTest;
    final isKeyFromRelayEnvironment = !store.hasKey && store.keyEnv.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        if (doesCallRealApi) ...[
          TextField(
            controller: store.baseUrlController,
            enabled: isEditable,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: l10n.api_address,
              hintText: 'https://api.groq.com/openai/v1',
              errorText: error == ProviderFormErrorEnum.invalidUrl
                  ? l10n.error_invalid_api_address
                  : null,
            ),
          ),
          TextField(
            controller: store.modelController,
            enabled: isEditable,
            decoration: InputDecoration(
              labelText: l10n.model,
              hintText: 'qwen/qwen3-32b',
              errorText: error == ProviderFormErrorEnum.missingModel
                  ? l10n.error_missing_model
                  : null,
            ),
          ),
        ],
        TextField(
          controller: store.keyController,
          enabled: isEditable,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            labelText: l10n.api_key,
            helperMaxLines: 2,
            helperText: [
              if (store.hasKey) l10n.api_key_keep,
              if (isKeyFromRelayEnvironment) l10n.api_key_from_x(store.keyEnv),
              l10n.api_key_write_only,
            ].join('. '),
          ),
        ),
        TextField(
          controller: store.extraBodyController,
          enabled: isEditable,
          minLines: 3,
          maxLines: 8,
          decoration: InputDecoration(
            labelText: l10n.extra_request_fields,
            hintText: '{"reasoning_effort": "none"}',
            alignLabelWithHint: true,
            errorText: error == ProviderFormErrorEnum.invalidExtraBody
                ? l10n.error_invalid_json
                : null,
          ),
        ),
      ],
    );
  }
}
