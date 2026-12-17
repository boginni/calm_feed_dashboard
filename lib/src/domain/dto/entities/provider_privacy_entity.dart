/// What a user is told about an LLM API before agreeing to send it titles.
///
/// Users agree to one [policyVersion]: changing any of these facts raises it, and everyone is asked again.
class ProviderPrivacyEntity {
  const ProviderPrivacyEntity({
    this.company = '',
    this.privacyUrl = '',
    this.trainsOnData,
    this.retention = '',
    this.region = '',
    this.policyVersion = 1,
  });

  /// Who runs it, such as "Groq".
  final String company;

  /// Its privacy policy, HTTPS; empty when not given.
  final String privacyUrl;

  /// Whether it trains models on what the relay sends; null when unknown.
  final bool? trainsOnData;

  /// How long it keeps requests, in words, such as "Not stored".
  final String retention;

  /// Where it processes requests, such as "United States".
  final String region;

  final int policyVersion;

  /// HTTPS or nothing.
  static bool isValidUrl(String url) {
    return url.isEmpty || RegExp(r'^https://\S+$').hasMatch(url);
  }

  /// These facts with the version users agree to: [savedPrivacy]'s when nothing a user is told changed, the next one
  /// otherwise, so everyone is asked again.
  ProviderPrivacyEntity versionedAfter(ProviderPrivacyEntity savedPrivacy) {
    return ProviderPrivacyEntity(
      company: company,
      privacyUrl: privacyUrl,
      trainsOnData: trainsOnData,
      retention: retention,
      region: region,
      policyVersion: isSameAs(savedPrivacy)
          ? savedPrivacy.policyVersion
          : savedPrivacy.policyVersion + 1,
    );
  }

  /// Whether a user would be told something different.
  bool isSameAs(ProviderPrivacyEntity otherPrivacy) {
    return company == otherPrivacy.company &&
        privacyUrl == otherPrivacy.privacyUrl &&
        trainsOnData == otherPrivacy.trainsOnData &&
        retention == otherPrivacy.retention &&
        region == otherPrivacy.region;
  }
}
