import 'package:flutter/material.dart';

import '../../../domain/dto/entities/audit_source_enum.dart';

/// The form of the user-access dialog.
class UserAccessStore extends ChangeNotifier {
  UserAccessStore({
    required this.userId,
    required this.email,
    required Set<AuditSourceEnum> allowedSources,
    required String monthlyLimit,
    bool? hasCustomUsage,
  }) : _allowedSources = allowedSources,
       _hasCustomUsage = hasCustomUsage,
       limitController = TextEditingController(text: monthlyLimit);

  /// Empty while editing the settings for everyone.
  final String userId;

  final String email;

  final TextEditingController limitController;

  Set<AuditSourceEnum> _allowedSources;

  bool _isSaving = false;

  bool? _hasCustomUsage;

  bool get isForEveryone => userId.isEmpty;

  /// A user's own settings in use; null for the settings for everyone.
  bool? get hasCustomUsage => _hasCustomUsage;

  set hasCustomUsage(bool? value) {
    _hasCustomUsage = value;
    notifyListeners();
  }

  /// The sources and limit can be changed: the settings for everyone, or a user's own.
  bool get canEditUsage => !isSaving && (_hasCustomUsage ?? true);

  Set<AuditSourceEnum> get allowedSources => _allowedSources;

  set allowedSources(Set<AuditSourceEnum> value) {
    _allowedSources = value;
    notifyListeners();
  }

  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  @override
  void dispose() {
    limitController.dispose();
    super.dispose();
  }
}
