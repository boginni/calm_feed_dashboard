import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_privacy_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const saved = ProviderPrivacyEntity(
    company: 'Groq',
    trainsOnData: false,
    retention: 'Not stored',
    policyVersion: 3,
  );

  test('keeps the version when users would be told the same', () {
    const typed = ProviderPrivacyEntity(
      company: 'Groq',
      trainsOnData: false,
      retention: 'Not stored',
    );

    expect(typed.versionedAfter(saved).policyVersion, 3);
  });

  test('raises the version when anything users are told changes', () {
    const typed = ProviderPrivacyEntity(
      company: 'Groq',
      trainsOnData: true,
      retention: 'Not stored',
    );

    expect(typed.versionedAfter(saved).policyVersion, 4);
  });

  test('accepts only https links or none', () {
    expect(ProviderPrivacyEntity.isValidUrl(''), isTrue);
    expect(
      ProviderPrivacyEntity.isValidUrl('https://groq.com/privacy'),
      isTrue,
    );
    expect(
      ProviderPrivacyEntity.isValidUrl('http://groq.com/privacy'),
      isFalse,
    );
  });
}
