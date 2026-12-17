/// Where the relay can get a verdict from, in the order it tries them.
enum AuditSourceEnum {
  /// A PC lending its GPU: the user's own first.
  host('host'),

  /// The free tiers of LLM APIs, while their daily allowance lasts.
  free('free'),

  /// A cheap paid LLM API, billed per use.
  paid('paid');

  const AuditSourceEnum(this.id);

  /// The name stored in Firestore.
  final String id;

  static AuditSourceEnum? fromId(String id) {
    for (final source in values) {
      if (source.id == id) {
        return source;
      }
    }

    return null;
  }
}
