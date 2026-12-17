import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../controllers/relay_form_error_enum.dart';
import '../controllers/relay_form_store.dart';

/// A relay server's id, name and address.
class RelayFormComponent extends StatelessWidget {
  const RelayFormComponent({super.key, required this.form});

  final RelayFormStore form;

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
                  enabled: isEditable && form.isNew,
                  decoration: InputDecoration(
                    labelText: l10n.relay_id,
                    helperText: l10n.relay_id_help,
                    errorText: switch (error) {
                      RelayFormErrorEnum.invalidId => l10n.error_invalid_id,
                      RelayFormErrorEnum.idTaken => l10n.error_id_taken,
                      _ => null,
                    },
                  ),
                ),
                second: TextField(
                  controller: form.nameController,
                  enabled: isEditable,
                  decoration: InputDecoration(
                    labelText: l10n.display_name,
                    hintText: l10n.home_pc,
                    errorText: error == RelayFormErrorEnum.missingName
                        ? l10n.error_missing_name
                        : null,
                  ),
                ),
              ),
              TextField(
                controller: form.urlController,
                enabled: isEditable,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  labelText: l10n.relay_address,
                  hintText: l10n.https_relay_example_com,
                  helperText: l10n.where_extensions_and_ai_hosts_reach_it,
                  helperMaxLines: 3,
                  errorText: error == RelayFormErrorEnum.invalidAddress
                      ? l10n.error_invalid_relay_address
                      : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
