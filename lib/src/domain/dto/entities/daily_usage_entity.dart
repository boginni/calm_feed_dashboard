import 'source_counts_entity.dart';

/// One day of one user's usage, or of everyone's.
class DailyUsageEntity {
  const DailyUsageEntity({
    required this.day,
    this.counts = const SourceCountsEntity(),
    this.tokensIn = 0,
    this.tokensOut = 0,
    this.costUsd = 0,
    this.hostTokensIn = 0,
    this.hostTokensOut = 0,
    this.itemsByDevice = const {},
    this.itemsBySite = const {},
  });

  /// The day, in UTC, as the relay counts it.
  final DateTime day;

  final SourceCountsEntity counts;

  /// Tokens the AI APIs counted, read by the relay from their answers.
  final int tokensIn;

  final int tokensOut;

  final double costUsd;

  /// Tokens the PCs lending their GPU spent, as each PC reported them.
  final int hostTokensIn;

  final int hostTokensOut;

  /// Items judged on each device, by device id.
  final Map<String, int> itemsByDevice;

  /// Titles sent from each social network (youtube, x, instagram, other).
  final Map<String, int> itemsBySite;

  /// Items the AI judged (cache included), what the monthly limit counts.
  int get items => counts.judged;
}
