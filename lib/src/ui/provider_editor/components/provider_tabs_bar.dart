import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../controllers/provider_editor_tab_enum.dart';

/// The API editor's tabs. Keeps a [TabController] only to animate the tab the store has selected.
class ProviderTabsBar extends StatefulWidget {
  const ProviderTabsBar({
    super.key,
    required this.selectedTab,
    required this.onSelected,
  });

  final ProviderEditorTabEnum selectedTab;

  final ValueChanged<ProviderEditorTabEnum> onSelected;

  @override
  State<ProviderTabsBar> createState() => _ProviderTabsBarState();
}

class _ProviderTabsBarState extends State<ProviderTabsBar>
    with SingleTickerProviderStateMixin {
  late final TabController tabController = TabController(
    length: ProviderEditorTabEnum.values.length,
    initialIndex: widget.selectedTab.index,
    vsync: this,
  );

  @override
  void didUpdateWidget(ProviderTabsBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    final hasTabChanged = widget.selectedTab != oldWidget.selectedTab;

    if (hasTabChanged) {
      tabController.animateTo(widget.selectedTab.index);
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return TabBar(
      controller: tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      onTap: (index) => widget.onSelected(ProviderEditorTabEnum.values[index]),
      tabs: [
        for (final tab in ProviderEditorTabEnum.values)
          Tab(
            text: switch (tab) {
              ProviderEditorTabEnum.general => l10n.general,
              ProviderEditorTabEnum.connection => l10n.connection,
              ProviderEditorTabEnum.limits => l10n.limits_and_prices,
              ProviderEditorTabEnum.privacy => l10n.what_users_are_told,
            },
          ),
      ],
    );
  }
}
