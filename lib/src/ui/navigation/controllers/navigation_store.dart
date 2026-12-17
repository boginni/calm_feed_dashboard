import 'package:flutter/foundation.dart';

/// Shared by every page in the drawer: whether the admin pages show, and for which account that was checked.
class NavigationStore extends ChangeNotifier {
  bool _isAdmin = false;

  String? _checkedUserId;

  bool get isAdmin => _isAdmin;

  /// Null until checked; another account signing in checks again.
  String? get checkedUserId => _checkedUserId;

  void setAdmin({required String userId, required bool isAdmin}) {
    _checkedUserId = userId;
    _isAdmin = isAdmin;
    notifyListeners();
  }
}
