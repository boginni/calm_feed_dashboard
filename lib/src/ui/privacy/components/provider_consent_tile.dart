import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/provider_config_entity.dart';
import '../privacy_colors.dart';
import '../privacy_tone_enum.dart';
import 'provider_terms_widget.dart';

/// An AI provider on one line, with whether it trains on titles: the switch is the consent, and its terms open
/// below on request.
class ProviderConsentTile extends StatelessWidget {
  const ProviderConsentTile({
    super.key,
    required this.provider,
    required this.isAllowed,
    required this.isExpanded,
    required this.onChanged,
    required this.onToggleDetails,
  });

  final ProviderConfigEntity provider;

  final bool isAllowed;

  final bool isExpanded;

  final ValueChanged<bool> onChanged;

  final VoidCallback onToggleDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = PrivacyColors(brightness: theme.brightness);
    final privacy = provider.privacy;
    final companyName = privacy.company.isEmpty ? provider.id : privacy.company;
    final trainingTone = switch (privacy.trainsOnData) {
      true => PrivacyToneEnum.exposed,
      false => PrivacyToneEnum.private,
      null => PrivacyToneEnum.caution,
    };

    final trainingLabel = switch (privacy.trainsOnData) {
      true => l10n.trains_on_your_titles,
      false => l10n.does_not_train_on_them,
      null => l10n.training_not_stated,
    };

    final trainingColor = colors.foregroundOf(trainingTone);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: onToggleDetails,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Row(
              spacing: 12,
              children: [
                Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: 2,
                    children: [
                      Text(companyName, style: theme.textTheme.titleSmall),
                      Row(
                        spacing: 4,
                        children: [
                          Icon(
                            colors.iconOf(trainingTone),
                            size: 14,
                            color: trainingColor,
                          ),
                          Flexible(
                            child: Text(
                              trainingLabel,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: trainingColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Switch(value: isAllowed, onChanged: onChanged),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(36, 0, 0, 12),
            child: ProviderTermsWidget(provider: provider),
          ),
      ],
    );
  }
}
