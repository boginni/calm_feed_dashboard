/// Reads a decoded Firestore document leniently: a missing or odd field is its default.
class MapReadingFormat {
  const MapReadingFormat(this.data);

  final Map<String, Object?> data;

  int integer(String fieldName) => switch (data[fieldName]) {
    final num number => number.toInt(),
    _ => 0,
  };

  int? optionalInteger(String fieldName) => switch (data[fieldName]) {
    final num number => number.toInt(),
    _ => null,
  };

  double decimal(String fieldName) => switch (data[fieldName]) {
    final num number => number.toDouble(),
    _ => 0,
  };

  String text(String fieldName) => switch (data[fieldName]) {
    final String text => text,
    _ => '',
  };

  bool flag(String fieldName) => data[fieldName] == true;

  /// The field's value when it is a boolean; null when missing or anything else.
  bool? optionalFlag(String fieldName) => switch (data[fieldName]) {
    final bool flag => flag,
    _ => null,
  };

  /// True unless the field is `false`: for switches that default to on.
  bool flagOn(String fieldName) => data[fieldName] != false;

  /// A time the relay writes as milliseconds since the epoch.
  DateTime? time(String fieldName) => switch (data[fieldName]) {
    final num milliseconds when milliseconds > 0 =>
      DateTime.fromMillisecondsSinceEpoch(milliseconds.toInt()),
    _ => null,
  };

  List<String> texts(String fieldName) => switch (data[fieldName]) {
    final List<Object?> values => [
      for (final listedValue in values)
        if (listedValue is String) listedValue,
    ],
    _ => const [],
  };

  MapReadingFormat child(String fieldName) =>
      MapReadingFormat(switch (data[fieldName]) {
        final Map<String, Object?> fields => fields,
        _ => const {},
      });

  Map<String, int> integers(String fieldName) => {
    for (final MapEntry(key: countName, value: count) in child(
      fieldName,
    ).data.entries)
      if (count is num) countName: count.toInt(),
  };
}
