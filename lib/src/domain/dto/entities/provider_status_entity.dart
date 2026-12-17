/// An LLM API the relay uses, as the relay last reported it.
class ProviderStatusEntity {
  const ProviderStatusEntity({
    required this.name,
    this.isFree = false,
    this.model = '',
    this.requestsToday = 0,
    this.failedToday = 0,
    this.leftToday,
    this.isConfigured = false,
    this.isCoolingDown = false,
    this.lastError = '',
  });

  final String name;

  final bool isFree;

  final String model;

  final int requestsToday;

  final int failedToday;

  /// Requests left in today's free allowance; null when it has none.
  final int? leftToday;

  /// Has an API key on the relay.
  final bool isConfigured;

  /// Resting after errors or a rate limit.
  final bool isCoolingDown;

  final String lastError;
}
