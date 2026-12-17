import 'audit_source_enum.dart';
import 'provider_config_entity.dart';

/// Who may audit a user's titles, as they chose it (`users/{uid}`: `consents`, `audit.sources`, `relayUrl`).
class PrivacyChoicesEntity {
  const PrivacyChoicesEntity({
    this.providers = const [],
    this.agreedPolicyVersions = const {},
    this.allowsGpuHosts = false,
    this.chosenSources = AuditSourceEnum.values,
  });

  /// The AI providers on offer, free ones first.
  final List<ProviderConfigEntity> providers;

  /// The privacy policy version the user agreed to, by provider id.
  final Map<String, int> agreedPolicyVersions;

  /// Calm Feed's own GPU hosts may audit the titles when the user's PCs are offline.
  final bool allowsGpuHosts;

  final List<AuditSourceEnum> chosenSources;

  bool get usesOwnPcs => chosenSources.contains(AuditSourceEnum.host);

  /// Agreed to its current policy: a newer policy asks again.
  bool isProviderAllowed(ProviderConfigEntity provider) {
    final agreedVersion = agreedPolicyVersions[provider.id] ?? 0;

    return agreedVersion >= provider.privacy.policyVersion;
  }

  bool get sharesWithAiProviders => providers.any(isProviderAllowed);

  bool get canRelayOpenTitles => allowsGpuHosts || sharesWithAiProviders;
}
