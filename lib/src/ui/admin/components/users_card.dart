import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/dto/entities/audit_source_enum.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';

/// Every user, most recently seen first, with what they may use: one row each.
class UsersCard extends StatelessWidget {
  const UsersCard({
    super.key,
    required this.users,
    required this.onEdit,
    required this.onCopy,
  });

  final List<UserProfileEntity> users;

  final ValueChanged<UserProfileEntity> onEdit;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();
    final numberFormat = NumberFormat.decimalPattern(locale);

    return SectionCard(
      title: l10n.users,
      subtitle: l10n.most_recently_seen_first,
      bodyPadding: EdgeInsets.zero,
      child: DenseTableWidget(
        emptyText: l10n.no_users_yet,
        columns: [
          DataColumn(label: Text(l10n.email)),
          DataColumn(label: Text(l10n.may_use)),
          DataColumn(label: Text(l10n.monthly_limit), numeric: true),
          DataColumn(label: Text(l10n.last_seen)),
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final user in users)
            DataRow(
              onSelectChanged: (isSelected) => onEdit(user),
              cells: [
                DataCell(
                  CopyableTextWidget(
                    text: user.email.isEmpty ? user.id : user.email,
                    copyTooltip: l10n.copy,
                    onCopy: () =>
                        onCopy(user.email.isEmpty ? user.id : user.email),
                  ),
                ),
                DataCell(
                  user.hasCustomUsage
                      ? Text(_sourcesText(user.allowedSources, l10n))
                      : Text(
                          l10n.settings_for_everyone,
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                ),
                DataCell(Text(_limitText(user, l10n, numberFormat))),
                DataCell(
                  Text(
                    user.lastSeen == null
                        ? '–'
                        : dateFormat.format(user.lastSeen!),
                  ),
                ),
                DataCell(
                  IconButton(
                    tooltip: l10n.edit,
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    onPressed: () => onEdit(user),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _sourcesText(List<AuditSourceEnum> sources, AppLocalizations l10n) {
    if (sources.isEmpty) {
      return l10n.keywords_only;
    }

    return [
      for (final source in sources)
        switch (source) {
          AuditSourceEnum.host => l10n.an_ai_host,
          AuditSourceEnum.free => l10n.free_apis,
          AuditSourceEnum.paid => l10n.paid_api,
        },
    ].join(', ');
  }

  String _limitText(
    UserProfileEntity user,
    AppLocalizations l10n,
    NumberFormat numberFormat,
  ) {
    final limit = user.monthlyLimit;

    if (limit == null) {
      return l10n.no_limit;
    }

    return numberFormat.format(limit);
  }
}
