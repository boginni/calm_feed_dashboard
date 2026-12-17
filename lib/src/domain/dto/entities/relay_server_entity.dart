/// A relay server, as an admin added it (`relays/{id}`).
class RelayServerEntity {
  const RelayServerEntity({
    required this.id,
    this.name = '',
    this.url = '',
    this.isPointedTo = false,
  });

  /// Its `relay_id`: lowercase letters, digits and dashes.
  final String id;

  final String name;

  /// Where extensions and PCs reach it; empty until an admin types it.
  final String url;

  /// Every extension is sent here (`config/relay`).
  final bool isPointedTo;

  /// An http:// or https:// address.
  static bool isValidAddress(String url) {
    return RegExp(r'^https?://[^ ]+$').hasMatch(url);
  }
}
