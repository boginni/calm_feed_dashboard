import 'package:flutter/material.dart';

import 'relay_form_error_enum.dart';

/// The form of the relay server editor.
class RelayFormStore extends ChangeNotifier {
  RelayFormStore({
    required this.isNew,
    String id = '',
    String name = '',
    String url = '',
  }) : idController = TextEditingController(text: id),
       nameController = TextEditingController(text: name),
       urlController = TextEditingController(text: url);

  /// Adding one, rather than editing.
  final bool isNew;

  final TextEditingController idController;

  final TextEditingController nameController;

  final TextEditingController urlController;

  bool _isSaving = false;

  RelayFormErrorEnum? _error;

  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  RelayFormErrorEnum? get error => _error;

  set error(RelayFormErrorEnum? value) {
    _error = value;
    notifyListeners();
  }

  @override
  void dispose() {
    idController.dispose();
    nameController.dispose();
    urlController.dispose();
    super.dispose();
  }
}
