import 'package:flutter/material.dart';

import '../navigation_section_enum.dart';
import 'navigation_menu.dart';

/// Every signed-in page: the drawer on the left (always open on wide windows), the page's bar and its body.
class NavigationFrameComponent extends StatelessWidget {
  const NavigationFrameComponent({
    super.key,
    required this.section,
    required this.isAdmin,
    required this.title,
    required this.body,
    required this.onSelect,
    this.actions = const [],
    this.onBack,
  });

  static const wideWidth = 1000.0;

  final NavigationSectionEnum section;

  final bool isAdmin;

  final String title;

  final Widget body;

  final ValueChanged<NavigationSectionEnum> onSelect;

  final List<Widget> actions;

  /// For a page opened from another, such as an editor from its list: a back arrow in the bar.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= wideWidth;
    final isNarrow = !isWide;
    final menu = NavigationMenu(
      selected: section,
      isAdmin: isAdmin,
      onSelect: (selected) {
        if (isNarrow) {
          Navigator.of(context).pop();
        }

        if (selected != section) {
          onSelect(selected);
        }
      },
    );
    final onBack = this.onBack;
    final page = Scaffold(
      appBar: AppBar(
        leading: onBack == null
            ? null
            : IconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              ),
        title: Text(title),
        actions: actions,
        automaticallyImplyLeading: isNarrow,
      ),
      drawer: isWide ? null : menu,
      body: body,
    );

    if (isNarrow) {
      return page;
    }

    return Material(
      child: Row(
        children: [
          SizedBox(width: 280, child: menu),
          const VerticalDivider(width: 1),
          Expanded(child: page),
        ],
      ),
    );
  }
}
