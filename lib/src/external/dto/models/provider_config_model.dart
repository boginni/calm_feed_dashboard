import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/provider_privacy_entity.dart';
import '../../../domain/dto/entities/provider_status_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';

/// `providers/{id}`, as admins write it and the relay reads it.
class ProviderConfigModel {
  const ProviderConfigModel(this.document, {this.status});

  final FirestoreDocumentModel document;

  /// Its entry in `status/relay`, if the relay has reported it.
  final ProviderStatusEntity? status;

  ProviderConfigEntity toEntity() {
    final fields = MapReadingFormat(document.data);

    return ProviderConfigEntity(
      id: document.id,
      isFree: fields.text('tier') == 'free',
      baseUrl: fields.text('baseUrl'),
      model: fields.text('model'),
      dailyRequests: fields.optionalInteger('dailyRequests'),
      priceInPerMillion: fields.decimal('priceInPerMillion'),
      priceOutPerMillion: fields.decimal('priceOutPerMillion'),
      extraBody: fields.child('extraBody').data,
      isEnabled: fields.flagOn('enabled'),
      order: fields.integer('order'),
      keyEnv: fields.text('keyEnv'),
      hasKey:
          fields.time('keySetAt') != null || (status?.isConfigured ?? false),
      privacy: ProviderPrivacyEntity(
        company: fields.text('company'),
        privacyUrl: fields.text('privacyUrl'),
        trainsOnData: fields.optionalFlag('trainsOnData'),
        retention: fields.text('retention'),
        region: fields.text('region'),
        policyVersion: fields.optionalInteger('policyVersion') ?? 1,
      ),
      isTest: fields.flag('fake'),
      resultLifetimeSeconds: fields.optionalInteger('resultLifetimeSeconds'),
      relayId: fields.text('relayId'),
      status: status,
    );
  }

  static Map<String, Object?> fieldsOf(ProviderConfigEntity provider) {
    return {
      'name': provider.id,
      'tier': provider.isFree ? 'free' : 'paid',
      'baseUrl': provider.baseUrl,
      'model': provider.model,
      'dailyRequests': provider.dailyRequests,
      'priceInPerMillion': provider.priceInPerMillion,
      'priceOutPerMillion': provider.priceOutPerMillion,
      'extraBody': provider.extraBody,
      'enabled': provider.isEnabled,
      'order': provider.order,
      'relayId': provider.relayId,
      'keyEnv': provider.keyEnv,
      'company': provider.privacy.company,
      'privacyUrl': provider.privacy.privacyUrl,
      'trainsOnData': provider.privacy.trainsOnData,
      'retention': provider.privacy.retention,
      'region': provider.privacy.region,
      'policyVersion': provider.privacy.policyVersion,
      'fake': provider.isTest,
      'resultLifetimeSeconds': provider.resultLifetimeSeconds,
    };
  }
}
