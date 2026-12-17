import '../../../domain/dto/entities/provider_status_entity.dart';
import '../../../domain/dto/entities/relay_status_entity.dart';
import 'firestore_document_model.dart';
import 'host_model.dart';
import 'map_reading_format.dart';

/// `status/relay`, written by the relay every minute.
class RelayStatusModel {
  const RelayStatusModel(this.document);

  final FirestoreDocumentModel document;

  RelayStatusEntity toEntity() {
    final fields = MapReadingFormat(document.data);
    final providers = fields.child('providers');
    final hosts = fields.child('hosts');

    return RelayStatusEntity(
      version: fields.text('version'),
      heartbeat: fields.time('heartbeat'),
      startedAt: fields.time('startedAt'),
      cacheSize: fields.integer('cacheSize'),
      providers: [
        for (final name in providers.data.keys)
          providerOf(name, providers.child(name)),
      ],
      hosts: [
        for (final id in hosts.data.keys)
          HostModel(id, hosts.child(id)).toEntity(),
      ],
    );
  }

  static ProviderStatusEntity providerOf(
    String name,
    MapReadingFormat fields,
  ) {
    return ProviderStatusEntity(
      name: name,
      isFree: fields.text('tier') == 'free',
      model: fields.text('model'),
      requestsToday: fields.integer('requestsToday'),
      failedToday: fields.integer('failedToday'),
      leftToday: fields.optionalInteger('leftToday'),
      isConfigured: fields.flag('configured'),
      isCoolingDown: fields.flag('coolingDown'),
      lastError: fields.text('lastError'),
    );
  }
}
