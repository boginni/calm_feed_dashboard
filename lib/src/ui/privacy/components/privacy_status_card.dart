import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/privacy_choices_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../privacy_tone_enum.dart';
import 'privacy_status_cell_widget.dart';

/// What the choices mean for the titles: the same questions, always in the same place and size, each answer
/// coloured by how exposed the titles are.
class PrivacyStatusCard extends StatelessWidget {
  const PrivacyStatusCard({
    super.key,
    required this.choices,
    this.oneRowWidth = 880,
  });

  final PrivacyChoicesEntity choices;

  /// From this width every answer sits in one row; under it, one answer per row.
  final double oneRowWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final allowedProviders = choices.providers
        .where(choices.isProviderAllowed)
        .toList();
    final allowedNames = allowedProviders.map(_nameOf).join(', ');
    final trainingNames = allowedProviders
        .where((provider) => provider.privacy.trainsOnData == true)
        .map(_nameOf)
        .join(', ');
    final unstatedTrainingNames = allowedProviders
        .where((provider) => provider.privacy.trainsOnData == null)
        .map(_nameOf)
        .join(', ');
    final hasThirdParties = allowedProviders.isNotEmpty;
    final cells = [
      PrivacyStatusCellWidget(
        question: l10n.are_titles_stored_online,
        answer: l10n.never,
        answerDetails: l10n.no_titles_never_are_verdicts_stay_on_each_device,
        tone: PrivacyToneEnum.private,
      ),
      PrivacyStatusCellWidget(
        question: l10n.can_the_relay_process_your_titles,
        answer: choices.canRelayOpenTitles
            ? l10n.in_memory_only
            : l10n.no_encrypted_end_to_end,
        answerDetails: choices.canRelayOpenTitles
            ? l10n.yes_only_in_memory_to_pass_them_on
            : l10n.no_encrypted_end_to_end_for_your_own_ai_host,
        tone: choices.canRelayOpenTitles
            ? PrivacyToneEnum.caution
            : PrivacyToneEnum.private,
      ),
      PrivacyStatusCellWidget(
        question: l10n.can_calm_feed_gpu_hosts_process_them,
        answer: choices.allowsGpuHosts
            ? l10n.when_your_ai_hosts_are_off
            : l10n.no_answer,
        answerDetails: choices.allowsGpuHosts
            ? l10n.yes_only_in_memory_when_your_ai_hosts_are_offline
            : '',
        tone: choices.allowsGpuHosts
            ? PrivacyToneEnum.caution
            : PrivacyToneEnum.private,
      ),
      PrivacyStatusCellWidget(
        question: l10n.can_third_parties_process_them,
        answer: hasThirdParties ? allowedNames : l10n.none,
        answerDetails: hasThirdParties
            ? l10n.yes_x_never_linked_to_you(allowedNames)
            : l10n.no_only_your_own_ai_hosts_and_calm_feed,
        tone: hasThirdParties
            ? PrivacyToneEnum.exposed
            : PrivacyToneEnum.private,
      ),
      PrivacyStatusCellWidget(
        question: l10n.can_they_train_ai_on_your_titles,
        answer: switch (null) {
          _ when trainingNames.isNotEmpty => l10n.yes_x(trainingNames),
          _ when unstatedTrainingNames.isNotEmpty => l10n.not_stated_by_x(
            unstatedTrainingNames,
          ),
          _ => l10n.no_answer,
        },
        tone: switch (null) {
          _ when trainingNames.isNotEmpty => PrivacyToneEnum.exposed,
          _ when unstatedTrainingNames.isNotEmpty => PrivacyToneEnum.caution,
          _ => PrivacyToneEnum.private,
        },
      ),
    ];

    return SectionCard(
      title: l10n.privacy_status,
      subtitle: l10n.local_model_and_own_key_are_set_in_the_extension,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 12.0;
          final isOneRow = constraints.maxWidth >= oneRowWidth;
          final columnCount = isOneRow ? cells.length : 1;

          final cellWidth =
              (constraints.maxWidth - spacing * (columnCount - 1)) /
              columnCount;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (final cell in cells) SizedBox(width: cellWidth, child: cell),
            ],
          );
        },
      ),
    );
  }

  String _nameOf(ProviderConfigEntity provider) {
    final company = provider.privacy.company;

    return company.isEmpty ? provider.id : company;
  }
}
