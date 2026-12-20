import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/privacy_choices_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import 'provider_consent_tile.dart';

/// Every choice of who may audit the titles, each on its own: one switch never changes another.
class AuditChoicesCard extends StatelessWidget {
  const AuditChoicesCard({
    super.key,
    required this.choices,
    required this.onOwnPcsChanged,
    required this.onGpuHostsChanged,
    required this.onProviderChanged,
    required this.expandedProviderIds,
    required this.onToggleProviderDetails,
  });

  final PrivacyChoicesEntity choices;

  final ValueChanged<bool> onOwnPcsChanged;

  final ValueChanged<bool> onGpuHostsChanged;

  final void Function(ProviderConfigEntity provider, bool isAllowed)
  onProviderChanged;

  final Set<String> expandedProviderIds;

  final ValueChanged<String> onToggleProviderDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return SectionCard(
      title: l10n.who_may_audit_your_titles,
      subtitle: l10n.titles_are_always_encrypted_choices_apply_to_every_device,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.lock_outline),
            value: choices.usesOwnPcs,
            onChanged: onOwnPcsChanged,
            title: Text(l10n.your_ai_hosts_through_the_relay),
            subtitle: Text(
              l10n.your_own_ai_hosts_registered_from_the_extension_end_to_end,
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.dns_outlined),
            value: choices.allowsGpuHosts,
            onChanged: onGpuHostsChanged,
            title: Text(l10n.calm_feed_gpu_hosts),
            subtitle: Text(
              l10n.audited_on_the_ai_hosts_admins_put_in_calm_feeds_infrastructure,
            ),
          ),
          const Divider(height: 24),
          Text(l10n.ai_providers, style: theme.textTheme.titleSmall),
          Text(
            l10n.allowing_one_agrees_to_its_terms_and_privacy_policy,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          if (choices.providers.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(l10n.no_ai_providers_are_offered_yet),
            ),

          for (final provider in choices.providers)
            ProviderConsentTile(
              provider: provider,
              isAllowed: choices.isProviderAllowed(provider),
              isExpanded: expandedProviderIds.contains(provider.id),
              onChanged: (isAllowed) => onProviderChanged(provider, isAllowed),
              onToggleDetails: () => onToggleProviderDetails(provider.id),
            ),
        ],
      ),
    );
  }
}
