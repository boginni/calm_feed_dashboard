import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/privacy_choices_entity.dart';
import '../dto/entities/provider_config_entity.dart';

abstract interface class PrivacyRepository {
  /// The signed-in user's choices; null before the extension has used the relay with this account.
  Future<Result<PrivacyChoicesEntity?>> loadPrivacyChoices();

  /// Agrees to the provider's current privacy policy, or withdraws.
  Future<Result<void>> saveProviderConsent(
    ProviderConfigEntity provider, {
    required bool isAllowed,
  });

  Future<Result<void>> saveGpuHostsConsent({required bool isAllowed});

  Future<Result<void>> saveOwnPcsUse({required bool isUsed});
}
