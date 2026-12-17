/// How many items each source judged, for one day or a whole period.
class SourceCountsEntity {
  const SourceCountsEntity({
    this.cache = 0,
    this.host = 0,
    this.free = 0,
    this.paid = 0,
    this.failed = 0,
  });

  /// Answered from the relay's memory, already judged for someone.
  final int cache;

  final int host;

  final int free;

  final int paid;

  /// No source could answer: the extension used its keywords.
  final int failed;

  int get judged => cache + host + free + paid;

  SourceCountsEntity operator +(SourceCountsEntity counts) {
    return SourceCountsEntity(
      cache: cache + counts.cache,
      host: host + counts.host,
      free: free + counts.free,
      paid: paid + counts.paid,
      failed: failed + counts.failed,
    );
  }
}
