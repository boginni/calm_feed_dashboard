import 'package:flutter/material.dart';

import 'host_form_error_enum.dart';

/// The form of the AI host editor.
class HostFormStore extends ChangeNotifier {
  HostFormStore({
    required String ownerId,
    required bool isShared,
    required bool isEnabled,
    String id = '',
    String name = '',
    String relayId = '',
  }) : _ownerId = ownerId,
       _relayId = relayId,
       _isShared = isShared,
       _isEnabled = isEnabled,
       idController = TextEditingController(text: id),
       nameController = TextEditingController(text: name);

  final TextEditingController idController;

  final TextEditingController nameController;

  String _ownerId;

  bool _isShared;

  bool _isEnabled;

  bool _isSaving = false;

  String _relayId;

  /// The relay; empty for the one users are pointed to.
  String get relayId => _relayId;

  set relayId(String value) {
    _relayId = value;
    notifyListeners();
  }

  HostFormErrorEnum? _error;

  /// Empty when it belongs to nobody.
  String get ownerId => _ownerId;

  set ownerId(String value) {
    _ownerId = value;
    notifyListeners();
  }

  bool get isShared => _isShared;

  set isShared(bool value) {
    _isShared = value;
    notifyListeners();
  }

  bool get isEnabled => _isEnabled;

  set isEnabled(bool value) {
    _isEnabled = value;
    notifyListeners();
  }

  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  HostFormErrorEnum? get error => _error;

  set error(HostFormErrorEnum? value) {
    _error = value;
    notifyListeners();
  }

  @override
  void dispose() {
    idController.dispose();
    nameController.dispose();
    super.dispose();
  }
}
