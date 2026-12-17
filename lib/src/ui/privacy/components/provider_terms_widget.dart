import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/provider_config_entity.dart';

/// An AI provider's model, plan and terms, label beside value.
class ProviderTermsWidget extends StatelessWidget {
  const ProviderTermsWidget({super.key, required this.provider});

  final ProviderConfigEntity provider;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final privacy = provider.privacy;
    final labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final factStyle = theme.textTheme.bodySmall;
    final labels = [
      l10n.model,
      l10n.tier,
      l10n.keeps_requests,
      l10n.region,
      l10n.privacy_policy_link,
    ];
    final facts = [
      provider.isTest ? l10n.test_provider : provider.model,
      provider.isFree ? l10n.free : l10n.paid,
      privacy.retention.isEmpty ? l10n.not_stated : privacy.retention,
      privacy.region.isEmpty ? l10n.not_stated : privacy.region,
      privacy.privacyUrl.isEmpty ? l10n.not_stated : privacy.privacyUrl,
    ];

    return Table(
      columnWidths: const {0: IntrinsicColumnWidth()},
      children: [
        for (var i = 0; i < labels.length; i++)
          TableRow(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16, bottom: 4),
                child: Text(labels[i], style: labelStyle),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: SelectableText(facts[i], style: factStyle),
              ),
            ],
          ),
      ],
    );
  }
}
