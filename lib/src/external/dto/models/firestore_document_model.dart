/// A Firestore document from the REST API, its values turned into plain Dart ones.
class FirestoreDocumentModel {
  const FirestoreDocumentModel({
    required this.id,
    required this.data,
  });

  factory FirestoreDocumentModel.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as String? ?? '';
    final fields = json['fields'] as Map<String, dynamic>? ?? const {};

    return FirestoreDocumentModel(
      id: name.split('/').last,
      data: {
        for (final MapEntry(key: fieldName, value: firestoreValue)
            in fields.entries)
          fieldName: decodeValue(firestoreValue as Map<String, dynamic>),
      },
    );
  }

  final String id;

  final Map<String, Object?> data;

  static Object? decodeValue(Map<String, dynamic> firestoreValue) {
    if (firestoreValue.containsKey('integerValue')) {
      return int.tryParse('${firestoreValue['integerValue']}') ?? 0;
    }

    if (firestoreValue.containsKey('doubleValue')) {
      return (firestoreValue['doubleValue'] as num).toDouble();
    }

    if (firestoreValue.containsKey('mapValue')) {
      final fields =
          (firestoreValue['mapValue'] as Map<String, dynamic>)['fields']
              as Map<String, dynamic>? ??
          const {};

      return {
        for (final MapEntry(key: fieldName, value: firestoreValue)
            in fields.entries)
          fieldName: decodeValue(firestoreValue as Map<String, dynamic>),
      };
    }

    if (firestoreValue.containsKey('arrayValue')) {
      final values =
          (firestoreValue['arrayValue'] as Map<String, dynamic>)['values']
              as List<dynamic>? ??
          const [];

      return [
        for (final listedValue in values)
          decodeValue(listedValue as Map<String, dynamic>),
      ];
    }

    return firestoreValue['stringValue'] ??
        firestoreValue['booleanValue'] ??
        firestoreValue['timestampValue'];
  }

  static Map<String, dynamic> encodeValue(Object? plainValue) {
    return switch (plainValue) {
      null => {'nullValue': null},
      final bool flag => {'booleanValue': flag},
      final int number => {'integerValue': '$number'},
      final double number => {'doubleValue': number},
      final String text => {'stringValue': text},
      final List<Object?> items => {
        'arrayValue': {
          'values': [
            for (final listedValue in items) encodeValue(listedValue),
          ],
        },
      },
      final Map<String, Object?> fields => {
        'mapValue': {
          'fields': {
            for (final MapEntry(key: fieldName, value: fieldValue)
                in fields.entries)
              fieldName: encodeValue(fieldValue),
          },
        },
      },
      _ => {'stringValue': '$plainValue'},
    };
  }
}
