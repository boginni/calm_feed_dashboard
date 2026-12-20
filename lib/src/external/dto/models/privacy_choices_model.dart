import '../../../domain/dto/entities/audit_source_enum.dart';
import '../../../domain/dto/entities/privacy_choices_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';
import 'user_profile_model.dart';

/// `users/{uid}`'s `consents` (`{providerId: {at, policyVersion}, sharedHosts: {at}}`), `audit.sources` and `relayUrl`.
class PrivacyChoicesModel {
  const PrivacyChoicesModel(this.document, {this.providers = const []});

  final FirestoreDocumentModel document;

  final List<ProviderConfigEntity> providers;

  static const gpuHostsConsentKey = 'sharedHosts';

  PrivacyChoicesEntity toEntity() {
    final fields = MapReadingFormat(document.data);
    final consents = fields.child('consents');
    final audit = fields.child('audit');
    final consentedProviderIds = consents.data.keys.where(
      (consentId) => consentId != gpuHostsConsentKey,
    );

    return PrivacyChoicesEntity(
      providers: providers,
      agreedPolicyVersions: {
        for (final providerId in consentedProviderIds)
          providerId:
              consents.child(providerId).optionalInteger('policyVersion') ?? 1,
      },
      allowsGpuHosts: consents.data.containsKey(gpuHostsConsentKey),
      chosenSources: audit.data.containsKey('sources')
          ? UserProfileModel.sourcesOf(audit.texts('sources'))
          : AuditSourceEnum.values,
    );
  }

  /// The enabled providers, free ones first, then in the order an admin set.
  static List<ProviderConfigEntity> offeredProviders(
    List<ProviderConfigEntity> allProviders,
  ) {
    final enabledProviders = allProviders
        .where((provider) => provider.isEnabled)
        .toList();

    enabledProviders.sort((firstProvider, secondProvider) {
      final isSameTier = firstProvider.isFree == secondProvider.isFree;

      if (isSameTier) {
        return firstProvider.order.compareTo(secondProvider.order);
      }

      return firstProvider.isFree ? -1 : 1;
    });

    return enabledProviders;
  }

  /// The saved consents, ready to be changed and written back whole.
  static Map<String, Object?> consentsOf(FirestoreDocumentModel document) {
    final consents = MapReadingFormat(document.data).child('consents').data;

    return {...consents};
  }
}
