import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dashboard_failures.dart';
import '../../domain/dto/entities/audit_source_enum.dart';
import '../../domain/dto/entities/privacy_choices_entity.dart';
import '../../domain/dto/entities/provider_config_entity.dart';
import '../../domain/repositories/privacy_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../dto/models/privacy_choices_model.dart';
import '../dto/models/provider_config_model.dart';
import '../dto/models/user_profile_model.dart';

class PrivacyRepositoryImpl implements PrivacyRepository {
  const PrivacyRepositoryImpl(this.firestore);

  final FirestoreDatasource firestore;

  @override
  Future<Result<PrivacyChoicesEntity?>> loadPrivacyChoices() async {
    try {
      final userId = await firestore.currentUserId();
      final profileDocument = await firestore.getDocument('users/$userId');

      if (profileDocument == null) {
        return const Result.success(null);
      }

      final providerDocuments = await firestore.queryDocuments('providers');
      final providers = PrivacyChoicesModel.offeredProviders([
        for (final document in providerDocuments)
          ProviderConfigModel(document).toEntity(),
      ]);

      return Result.success(
        PrivacyChoicesModel(profileDocument, providers: providers).toEntity(),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveProviderConsent(
    ProviderConfigEntity provider, {
    required bool isAllowed,
  }) async {
    try {
      final userId = await firestore.currentUserId();
      final profileDocument = await firestore.getDocument('users/$userId');

      if (profileDocument == null) {
        throw const SignedOutFailure();
      }

      final consents = PrivacyChoicesModel.consentsOf(profileDocument);

      if (isAllowed) {
        consents[provider.id] = {
          'at': DateTime.now().millisecondsSinceEpoch,
          'policyVersion': provider.privacy.policyVersion,
        };
      } else {
        consents.remove(provider.id);
      }

      await firestore.updateFields('users/$userId', {'consents': consents});

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveGpuHostsConsent({required bool isAllowed}) async {
    try {
      final userId = await firestore.currentUserId();
      final profileDocument = await firestore.getDocument('users/$userId');

      if (profileDocument == null) {
        throw const SignedOutFailure();
      }

      final consents = PrivacyChoicesModel.consentsOf(profileDocument);

      if (isAllowed) {
        consents[PrivacyChoicesModel.gpuHostsConsentKey] = {
          'at': DateTime.now().millisecondsSinceEpoch,
        };
      } else {
        consents.remove(PrivacyChoicesModel.gpuHostsConsentKey);
      }

      await firestore.updateFields('users/$userId', {'consents': consents});

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<void>> saveOwnPcsUse({required bool isUsed}) async {
    try {
      final userId = await firestore.currentUserId();
      final profileDocument = await firestore.getDocument('users/$userId');

      if (profileDocument == null) {
        throw const SignedOutFailure();
      }

      final chosenSources = {
        ...PrivacyChoicesModel(profileDocument).toEntity().chosenSources,
      };

      if (isUsed) {
        chosenSources.add(AuditSourceEnum.host);
      } else {
        chosenSources.remove(AuditSourceEnum.host);
      }

      await firestore.updateFields('users/$userId', {
        'audit': {'sources': UserProfileModel.idsOf(chosenSources.toList())},
      });

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
