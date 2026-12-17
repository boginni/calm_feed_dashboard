import 'package:flutter/material.dart';

/// One source in the usage breakdown: its name, its colour in the chart and how many items it answered.
class SourceShareRecord {
  const SourceShareRecord({
    required this.label,
    required this.color,
    required this.count,
  });

  final String label;

  final Color color;

  final int count;
}
