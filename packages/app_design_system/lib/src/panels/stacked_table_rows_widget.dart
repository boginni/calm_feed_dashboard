import 'package:flutter/material.dart';

/// A table for phones: each row a block of label and value lines, tapped like the row it stands for.
class StackedTableRowsWidget extends StatelessWidget {
  const StackedTableRowsWidget({
    super.key,
    required this.columns,
    required this.rows,
    this.labelWidth = 112,
  });

  final List<DataColumn> columns;

  final List<DataRow> rows;

  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final labelStyle = theme.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final row in rows)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: scheme.outlineVariant)),
            ),
            child: InkWell(
              onTap: row.onSelectChanged == null
                  ? null
                  : () => row.onSelectChanged?.call(true),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 4,
                  children: [
                    for (var i = 0; i < row.cells.length; i++)
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 28),
                        child: Row(
                          children: [
                            SizedBox(
                              width: labelWidth,
                              child: DefaultTextStyle.merge(
                                style: labelStyle,
                                child: columns[i].label,
                              ),
                            ),
                            Expanded(
                              child: DefaultTextStyle.merge(
                                style: theme.textTheme.bodyMedium,
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: row.cells[i].child,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
