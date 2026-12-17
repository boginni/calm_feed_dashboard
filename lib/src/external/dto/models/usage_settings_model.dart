import '../../../domain/dto/entities/usage_settings_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';
import 'user_profile_model.dart';

/// `config/usage`: written by the relay on its first start (every source, no limit), then by admins.
class UsageSettingsModel {
  const UsageSettingsModel(this.document);

  /// Null before the relay has run: every source, no limit.
  final FirestoreDocumentModel? document;

  UsageSettingsEntity toEntity() {
    final documentFields = document?.data;

    if (documentFields == null) {
      return const UsageSettingsEntity();
    }

    final fields = MapReadingFormat(documentFields);

    return UsageSettingsEntity(
      allowedSources: UserProfileModel.sourcesOf(
        fields.texts('allowedSources'),
      ),
      monthlyLimit: fields.optionalInteger('monthlyLimit'),
    );
  }

  static Map<String, dynamic> fieldsOf(UsageSettingsEntity settings) => {
    'allowedSources': UserProfileModel.idsOf(settings.allowedSources),
    'monthlyLimit': settings.monthlyLimit,
  };
}
