import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import '../controllers/provider_form_error_enum.dart';
import '../controllers/provider_form_store.dart';
import 'relay_choice_field.dart';

/// An API's id, whether it is used, its tier and which relays use it.
class ProviderGeneralComponent extends StatelessWidget {
  const ProviderGeneralComponent({
    super.key,
    required this.store,
    required this.relays,
    required this.isEditable,
    required this.onEnabledChanged,
    required this.onFreeChanged,
    required this.onTestChanged,
    required this.onRelayChanged,
  });

  final ProviderFormStore store;

  final List<RelayServerEntity> relays;

  final bool isEditable;

  final ValueChanged<bool> onEnabledChanged;

  final ValueChanged<bool> onFreeChanged;

  final ValueChanged<bool> onTestChanged;

  final ValueChanged<String> onRelayChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = store.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        TextField(
          controller: store.idController,
          enabled: isEditable && store.isNew,
          decoration: InputDecoration(
            labelText: l10n.api_id,
            helperText: l10n.api_id_help,
            errorText: switch (error) {
              ProviderFormErrorEnum.invalidId => l10n.error_invalid_id,
              ProviderFormErrorEnum.idTaken => l10n.error_id_taken,
              _ => null,
            },
          ),
        ),
        RelayChoiceField(
          relayId: store.relayId,
          relays: relays,
          emptyLabel: l10n.every_relay,
          onChanged: isEditable ? onRelayChanged : null,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: store.isEnabled,
          onChanged: isEditable ? onEnabledChanged : null,
          title: Text(l10n.in_use),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: store.isFree,
          onChanged: isEditable ? onFreeChanged : null,
          title: Text(l10n.free_tier),
          subtitle: Text(l10n.free_tier_help),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: store.isTest,
          onChanged: isEditable ? onTestChanged : null,
          title: Text(l10n.test_provider),
          subtitle: Text(l10n.test_provider_help),
        ),
      ],
    );
  }
}
