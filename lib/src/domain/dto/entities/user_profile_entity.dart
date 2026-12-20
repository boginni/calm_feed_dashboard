import 'audit_source_enum.dart';

/// What the relay knows about a user: what they may use, what they chose, and their limit.
class UserProfileEntity {
  const UserProfileEntity({
    required this.id,
    this.email = '',
    this.allowedSources = const [],
    this.chosenSources = AuditSourceEnum.values,
    this.monthlyLimit,
    this.hasCustomUsage = false,
    this.lastSeen,
  });

  final String id;

  final String email;

  /// Set by an admin: this user's own settings, or the ones for everyone.
  final List<AuditSourceEnum> allowedSources;

  /// Set by the user; only the allowed ones are used.
  final List<AuditSourceEnum> chosenSources;

  /// Items a month; null is no limit.
  final int? monthlyLimit;

  /// The sources and limit are this user's own; otherwise they're the ones for everyone.
  final bool hasCustomUsage;

  final DateTime? lastSeen;

  List<AuditSourceEnum> get usedSources {
    return AuditSourceEnum.values.where((source) {
      final isAllowed = allowedSources.contains(source);
      final isChosen = chosenSources.contains(source);

      return isAllowed && isChosen;
    }).toList();
  }
}
