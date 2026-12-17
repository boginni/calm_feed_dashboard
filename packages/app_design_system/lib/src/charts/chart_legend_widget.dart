import 'package:flutter/material.dart';

import 'legend_item_entity.dart';

/// A row of coloured dots with what each colour stands for, wrapping when narrow.
class ChartLegendWidget extends StatelessWidget {
  const ChartLegendWidget({
    super.key,
    required this.items,
  });

  final List<LegendItemEntity> items;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;

    return Wrap(
      spacing: 16,
      runSpacing: 6,
      children: [
        for (final legendItem in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: legendItem.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(legendItem.label, style: style),
            ],
          ),
      ],
    );
  }
}
