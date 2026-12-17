import 'package:flutter/material.dart';

import 'stacked_table_rows_widget.dart';

/// A compact data table that fills its panel's width and scrolls sideways when its columns don't fit; on phones,
/// each row becomes a block of label and value lines.
class DenseTableWidget extends StatelessWidget {
  const DenseTableWidget({
    super.key,
    required this.columns,
    required this.rows,
    this.emptyText = '',
    this.stackedWidth = 600,
  });

  final List<DataColumn> columns;

  final List<DataRow> rows;

  /// Shown in place of the table when it has no rows.
  final String emptyText;

  /// Below this width each row is stacked.
  final double stackedWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Text(
          emptyText,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isStacked = constraints.maxWidth < stackedWidth;

        if (isStacked) {
          return StackedTableRowsWidget(columns: columns, rows: rows);
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              columns: columns,
              rows: rows,
              showCheckboxColumn: false,
              horizontalMargin: 16,
              columnSpacing: 24,
              headingRowHeight: 36,
              dataRowMinHeight: 44,
              dataRowMaxHeight: 56,
              dividerThickness: 1,
              border: TableBorder(
                top: BorderSide(color: scheme.outlineVariant),
                horizontalInside: BorderSide(color: scheme.outlineVariant),
              ),
              headingRowColor: WidgetStatePropertyAll(
                scheme.surfaceContainerLow,
              ),
              headingTextStyle: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
              dataTextStyle: theme.textTheme.bodyMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        );
      },
    );
  }
}
