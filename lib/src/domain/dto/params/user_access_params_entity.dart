import '../entities/audit_source_enum.dart';

/// What an admin lets a user use.
class UserAccessParamsEntity {
  const UserAccessParamsEntity({
    required this.userId,
    required this.allowedSources,
    required this.monthlyLimit,
    this.hasCustomUsage = true,
  });

  final String userId;

  final List<AuditSourceEnum> allowedSources;

  /// Null is no limit.
  final int? monthlyLimit;

  /// False: the user follows the settings for everyone, and the two above aren't saved.
  final bool hasCustomUsage;
}
