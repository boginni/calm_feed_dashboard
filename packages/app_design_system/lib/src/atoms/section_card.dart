import 'package:flutter/material.dart';

import 'compact_buttons_widget.dart';

/// A titled panel holding one section of a page: flat on the page's background, outlined, so what is inside keeps
/// the page's contrast.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.child,
    this.subtitle = '',
    this.trailing,
    this.bodyPadding = const EdgeInsets.fromLTRB(16, 0, 16, 16),
  });

  final String title;

  final String subtitle;

  final Widget child;

  /// Shown at the end of the title row, such as a button.
  final Widget? trailing;

  /// Zero lets a table reach the panel's edges.
  final EdgeInsets bodyPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final trailing = this.trailing;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (subtitle.isNotEmpty)
                          Text(
                            subtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (trailing != null) CompactButtonsWidget(child: trailing),
                ],
              ),
            ),
          ),
          Padding(padding: bodyPadding, child: child),
        ],
      ),
    );
  }
}
