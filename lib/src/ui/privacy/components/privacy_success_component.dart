import 'package:flutter/material.dart';

import '../../../domain/dto/entities/privacy_choices_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../navigation/components/card_columns_component.dart';
import 'audit_choices_card.dart';
import 'privacy_status_card.dart';

class PrivacySuccessComponent extends StatelessWidget {
  const PrivacySuccessComponent({
    super.key,
    required this.choices,
    required this.isSaving,
    required this.onOwnPcsChanged,
    required this.onGpuHostsChanged,
    required this.onProviderChanged,
    required this.expandedProviderIds,
    required this.onToggleProviderDetails,
  });

  final PrivacyChoicesEntity choices;

  final bool isSaving;

  final ValueChanged<bool> onOwnPcsChanged;

  final ValueChanged<bool> onGpuHostsChanged;

  final void Function(ProviderConfigEntity provider, bool isAllowed)
  onProviderChanged;

  final Set<String> expandedProviderIds;

  final ValueChanged<String> onToggleProviderDetails;

  @override
  Widget build(BuildContext context) {
    return CardColumnsComponent(
      left: [
        PrivacyStatusCard(choices: choices),
        AuditChoicesCard(
          choices: choices,
          onOwnPcsChanged: onOwnPcsChanged,
          onGpuHostsChanged: onGpuHostsChanged,
          onProviderChanged: onProviderChanged,
          expandedProviderIds: expandedProviderIds,
          onToggleProviderDetails: onToggleProviderDetails,
        ),
      ],
    );
  }
}
