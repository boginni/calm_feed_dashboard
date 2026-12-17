import '../../../domain/dto/entities/device_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';

/// `users/{uid}/devices/{id}`, written by the relay.
class DeviceModel {
  const DeviceModel(this.document);

  final FirestoreDocumentModel document;

  DeviceEntity toEntity() {
    final fields = MapReadingFormat(document.data);

    return DeviceEntity(
      id: document.id,
      name: fields.text('name'),
      browser: fields.text('browser'),
      platform: fields.text('platform'),
      version: fields.text('version'),
      lastSeen: fields.time('lastSeen'),
      items: fields.integer('items'),
    );
  }
}
