import '../../../domain/dto/entities/host_entity.dart';
import 'map_reading_format.dart';

/// A host in `hosts/{id}`, or in `status/relay`'s `hosts`, written by the relay.
class HostModel {
  const HostModel(this.id, this.fields);

  final String id;

  final MapReadingFormat fields;

  HostEntity toEntity() {
    return HostEntity(
      id: id,
      name: fields.text('name'),
      ownerId: fields.text('owner'),
      isShared: fields.flag('shared'),
      isEnabled: fields.flagOn('enabled'),
      isOnline: fields.flag('online'),
      model: fields.text('model'),
      isModelLoaded: fields.flag('loaded'),
      lastSeen: fields.time('lastSeen'),
      answeredToday: fields.integer('answeredToday'),
      waiting: fields.integer('waiting'),
      relayId: fields.text('relayId'),
    );
  }
}
