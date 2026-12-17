import 'package:calm_feed_dashboard/src/domain/dto/entities/privacy_choices_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_config_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/provider_privacy_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const groqProvider = ProviderConfigEntity(
    id: 'groq-free',
    isFree: true,
    privacy: ProviderPrivacyEntity(policyVersion: 2),
  );

  test(
    'given a consent to an older privacy policy '
    'when the provider is checked '
    'then it is not allowed until the user agrees again',
    () {
      const choices = PrivacyChoicesEntity(
        providers: [groqProvider],
        agreedPolicyVersions: {'groq-free': 1},
      );

      expect(choices.isProviderAllowed(groqProvider), isFalse);
      expect(choices.canRelayOpenTitles, isFalse);
    },
  );

  test(
    'given a consent to the current privacy policy '
    'when the choices are checked '
    'then the relay opens titles for it',
    () {
      const choices = PrivacyChoicesEntity(
        providers: [groqProvider],
        agreedPolicyVersions: {'groq-free': 2},
      );

      expect(choices.isProviderAllowed(groqProvider), isTrue);
      expect(choices.canRelayOpenTitles, isTrue);
    },
  );
}
