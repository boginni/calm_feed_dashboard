import 'audit_source_enum.dart';

/// What every user may use and how much (config/usage), unless an admin gives one user their own settings.
class UsageSettingsEntity {
  const UsageSettingsEntity({
    this.allowedSources = AuditSourceEnum.values,
    this.monthlyLimit,
  });

  final List<AuditSourceEnum> allowedSources;

  /// Items a month; null is no limit.
  final int? monthlyLimit;
}
