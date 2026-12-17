/// A PC lending its GPU to the relay.
class HostEntity {
  const HostEntity({
    required this.id,
    this.name = '',
    this.ownerId = '',
    this.isShared = false,
    this.isEnabled = true,
    this.isOnline = false,
    this.model = '',
    this.isModelLoaded = false,
    this.lastSeen,
    this.answeredToday = 0,
    this.waiting = 0,
    this.relayId = '',
  });

  final String id;

  /// The relay it connects to; empty for the one users are pointed to.
  final String relayId;

  final String name;

  final String ownerId;

  /// Answers other users too, not only its owner.
  final bool isShared;

  /// Switched on by an admin; an off PC is refused by the relay.
  final bool isEnabled;

  final bool isOnline;

  final String model;

  final bool isModelLoaded;

  final DateTime? lastSeen;

  final int answeredToday;

  /// Batches waiting for it.
  final int waiting;
}
