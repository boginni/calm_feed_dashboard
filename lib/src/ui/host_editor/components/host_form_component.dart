import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import '../controllers/host_form_error_enum.dart';
import '../controllers/host_form_store.dart';
import 'host_owner_field.dart';
import 'relay_choice_field.dart';

/// A PC's id, name, owner, relay and switches.
class HostFormComponent extends StatelessWidget {
  const HostFormComponent({
    super.key,
    required this.form,
    required this.users,
    required this.relays,
    required this.onOwnerChanged,
    required this.onRelayChanged,
    required this.onSharedChanged,
    required this.onEnabledChanged,
  });

  final HostFormStore form;

  final List<UserProfileEntity> users;

  final List<RelayServerEntity> relays;

  final ValueChanged<String> onOwnerChanged;

  final ValueChanged<String> onRelayChanged;

  final ValueChanged<bool> onSharedChanged;

  final ValueChanged<bool> onEnabledChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListenableBuilder(
      listenable: form,
      builder: (context, child) {
        final error = form.error;
        final isEditable = !form.isSaving;

        return FormBodyWidget(
          isSaving: form.isSaving,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              FieldPairWidget(
                first: TextField(
                  controller: form.idController,
                  readOnly: true,
                  decoration: InputDecoration(labelText: l10n.ai_host_id),
                ),
                second: TextField(
                  controller: form.nameController,
                  enabled: isEditable,
                  decoration: InputDecoration(
                    labelText: l10n.display_name,
                    hintText: l10n.my_ai_host,
                    errorText: error == HostFormErrorEnum.missingName
                        ? l10n.error_missing_name
                        : null,
                  ),
                ),
              ),
              HostOwnerField(
                ownerId: form.ownerId,
                users: users,
                onChanged: isEditable ? onOwnerChanged : null,
              ),
              RelayChoiceField(
                relayId: form.relayId,
                relays: relays,
                emptyLabel: l10n.the_relay_users_are_pointed_to,
                onChanged: isEditable ? onRelayChanged : null,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: form.isEnabled,
                onChanged: isEditable ? onEnabledChanged : null,
                title: Text(l10n.in_use),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: form.isShared,
                onChanged: isEditable ? onSharedChanged : null,
                title: Text(l10n.in_the_infrastructure),
              ),
            ],
          ),
        );
      },
    );
  }
}
