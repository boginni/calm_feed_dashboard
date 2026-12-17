import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/audit_source_enum.dart';
import '../../../domain/dto/entities/usage_settings_entity.dart';

/// What every user without their own settings may use, and its monthly limit.
class UsageSettingsCard extends StatelessWidget {
  const UsageSettingsCard({
    super.key,
    required this.settings,
    required this.onEdit,
  });

  final UsageSettingsEntity settings;

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final limit = settings.monthlyLimit;
    final sources = settings.allowedSources.isEmpty
        ? l10n.keywords_only
        : [
            for (final source in settings.allowedSources)
              switch (source) {
                AuditSourceEnum.host => l10n.an_ai_host,
                AuditSourceEnum.free => l10n.free_apis,
                AuditSourceEnum.paid => l10n.paid_api,
              },
          ].join(', ');

    return SectionCard(
      title: l10n.usage_for_everyone,
      subtitle: l10n.usage_for_everyone_subtitle,
      trailing: OutlinedButton.icon(
        onPressed: onEdit,
        icon: const Icon(Icons.edit_outlined, size: 18),
        label: Text(l10n.edit),
      ),
      child: Row(
        spacing: 32,
        children: [
          Flexible(
            child: MetricWidget(value: sources, label: l10n.may_use),
          ),
          Flexible(
            child: MetricWidget(
              value: limit == null
                  ? l10n.no_limit
                  : NumberFormat.decimalPattern(locale).format(limit),
              label: l10n.monthly_limit,
            ),
          ),
        ],
      ),
    );
  }
}
