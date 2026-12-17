/// A browser where the user signed in to Calm Feed.
class DeviceEntity {
  const DeviceEntity({
    required this.id,
    this.name = '',
    this.browser = '',
    this.platform = '',
    this.version = '',
    this.lastSeen,
    this.items = 0,
  });

  final String id;

  final String name;

  final String browser;

  final String platform;

  /// The extension's version on this device.
  final String version;

  final DateTime? lastSeen;

  /// Items judged on this device since it was first seen.
  final int items;
}
