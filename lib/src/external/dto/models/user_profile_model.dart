import '../../../domain/dto/entities/audit_source_enum.dart';
import '../../../domain/dto/entities/usage_settings_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';

/// `users/{uid}`: created by the relay, its access set by admins and its chosen sources by the user.
class UserProfileModel {
  const UserProfileModel(
    this.document, {
    this.usageSettings = const UsageSettingsEntity(),
  });

  final FirestoreDocumentModel document;

  /// Used unless the admin gave this user their own settings (customUsage).
  final UsageSettingsEntity usageSettings;

  UserProfileEntity toEntity() {
    final fields = MapReadingFormat(document.data);
    final chosen = fields.child('audit').data.containsKey('sources')
        ? sourcesOf(fields.child('audit').texts('sources'))
        : AuditSourceEnum.values;
    final hasCustomUsage = fields.flag('customUsage');

    return UserProfileEntity(
      id: document.id,
      email: fields.text('email'),
      allowedSources: hasCustomUsage
          ? sourcesOf(fields.texts('allowedSources'))
          : usageSettings.allowedSources,
      chosenSources: chosen,
      monthlyLimit: hasCustomUsage
          ? fields.optionalInteger('monthlyLimit')
          : usageSettings.monthlyLimit,
      hasCustomUsage: hasCustomUsage,
      lastSeen: fields.time('lastSeen'),
    );
  }

  static List<AuditSourceEnum> sourcesOf(List<String> ids) => [
    for (final id in ids) ?AuditSourceEnum.fromId(id),
  ];

  static List<String> idsOf(List<AuditSourceEnum> sources) {
    final sourcesInOrder = AuditSourceEnum.values.where(sources.contains);

    return [
      for (final source in sourcesInOrder) source.id,
    ];
  }
}
