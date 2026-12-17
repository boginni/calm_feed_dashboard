/// A PC as an admin sets it up (`hosts/{id}`).
class HostParamsEntity {
  const HostParamsEntity({
    required this.id,
    required this.name,
    this.ownerId = '',
    this.isShared = false,
    this.isEnabled = true,
    this.relayId = '',
  });

  final String id;

  final String name;

  /// Empty when it belongs to nobody, and only answers as a shared PC.
  final String ownerId;

  final bool isShared;

  final bool isEnabled;

  /// The relay it connects to; empty for the one users are pointed to.
  final String relayId;
}
