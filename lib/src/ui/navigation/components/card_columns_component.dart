import 'package:flutter/material.dart';

/// A page's panels: two columns side by side on wide windows when the page has a right column, one otherwise,
/// with less padding on phones.
class CardColumnsComponent extends StatelessWidget {
  const CardColumnsComponent({
    super.key,
    required this.left,
    this.right = const [],
    this.top = const [],
    this.phoneWidth = 600,
  });

  static const twoColumnWidth = 900.0;

  /// Full width, above the columns.
  final List<Widget> top;

  final List<Widget> left;

  final List<Widget> right;

  /// Below this width the padding and gaps shrink.
  final double phoneWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide =
            constraints.maxWidth >= twoColumnWidth && right.isNotEmpty;
        final isPhone = constraints.maxWidth < phoneWidth;

        return SingleChildScrollView(
          padding: EdgeInsets.all(isPhone ? 12 : 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: isPhone ? 12 : 16,
                children: [
                  ...top,
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: isPhone ? 12 : 16,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: isPhone ? 12 : 16,
                            children: left,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: isPhone ? 12 : 16,
                            children: right,
                          ),
                        ),
                      ],
                    )
                  else ...[
                    ...left,
                    ...right,
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
