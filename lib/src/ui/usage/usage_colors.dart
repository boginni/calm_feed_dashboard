import 'package:flutter/material.dart';

/// The colour of each source in the usage charts, from the bottom of a bar up.
class UsageColors {
  const UsageColors({
    required this.cache,
    required this.host,
    required this.free,
    required this.paid,
    required this.failed,
  });

  UsageColors.fromScheme(ColorScheme scheme)
    : cache = scheme.secondary,
      host = scheme.primary,
      free = scheme.tertiary,
      paid = const Color(0xFFC77D2E),
      failed = scheme.outlineVariant;

  final Color cache;

  final Color host;

  final Color free;

  final Color paid;

  final Color failed;

  List<Color> get stack => [cache, host, free, paid, failed];
}
