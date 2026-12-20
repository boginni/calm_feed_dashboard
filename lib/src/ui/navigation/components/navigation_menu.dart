import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../navigation_section_enum.dart';

/// The drawer's pages: everyone's usage, yours, the account and, for admins, the admin pages.
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({
    super.key,
    required this.selected,
    required this.isAdmin,
    required this.onSelect,
  });

  final NavigationSectionEnum selected;

  final bool isAdmin;

  final ValueChanged<NavigationSectionEnum> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final sections = NavigationSectionEnum.values.where((section) {
      final isOpenToEveryone = section.isAdminOnly == false;

      return isAdmin || isOpenToEveryone;
    }).toList();

    return NavigationDrawer(
      selectedIndex: sections.indexOf(selected),
      onDestinationSelected: (index) => onSelect(sections[index]),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 16, 16),
          child: Row(
            spacing: 12,
            children: [
              Icon(Icons.spa_outlined, color: theme.colorScheme.primary),
              Text(l10n.calm_feed, style: theme.textTheme.titleMedium),
            ],
          ),
        ),

        for (final section in sections) ...[
          if (section == NavigationSectionEnum.admin)
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 16, 16, 8),
              child: Text(l10n.admin, style: theme.textTheme.labelMedium),
            ),
          NavigationDrawerDestination(
            icon: Icon(switch (section) {
              NavigationSectionEnum.everyone => Icons.public_outlined,
              NavigationSectionEnum.yours => Icons.insights_outlined,
              NavigationSectionEnum.aiHosts => Icons.memory_outlined,
              NavigationSectionEnum.privacy => Icons.shield_outlined,
              NavigationSectionEnum.account => Icons.person_outline,
              NavigationSectionEnum.appearance => Icons.palette_outlined,
              NavigationSectionEnum.admin =>
                Icons.admin_panel_settings_outlined,
              NavigationSectionEnum.infrastructure => Icons.dns_outlined,
              NavigationSectionEnum.aiProviders => Icons.cloud_outlined,
              NavigationSectionEnum.testData => Icons.science_outlined,
            }),
            label: Text(switch (section) {
              NavigationSectionEnum.everyone => l10n.everyone,
              NavigationSectionEnum.yours => l10n.your_usage,
              NavigationSectionEnum.aiHosts => l10n.ai_hosts,
              NavigationSectionEnum.privacy => l10n.audit_and_privacy,
              NavigationSectionEnum.account => l10n.account,
              NavigationSectionEnum.appearance => l10n.appearance,
              NavigationSectionEnum.admin => l10n.admin_overview,
              NavigationSectionEnum.infrastructure => l10n.infrastructure,
              NavigationSectionEnum.aiProviders => l10n.third_party_ai,
              NavigationSectionEnum.testData => l10n.test_data,
            }),
          ),
        ],
      ],
    );
  }
}
