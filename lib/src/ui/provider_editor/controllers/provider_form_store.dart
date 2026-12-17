import 'package:flutter/material.dart';

import '../../../domain/dto/entities/provider_privacy_entity.dart';
import 'provider_editor_tab_enum.dart';
import 'provider_form_error_enum.dart';

/// The form of the API editor.
class ProviderFormStore extends ChangeNotifier {
  ProviderFormStore({
    required this.isNew,
    required this.order,
    required this.keyEnv,
    required this.hasKey,
    required bool isFree,
    required bool isEnabled,
    String id = '',
    String baseUrl = '',
    String model = '',
    String dailyRequests = '',
    String priceInPerMillion = '',
    String priceOutPerMillion = '',
    String extraBody = '',
    this.privacy = const ProviderPrivacyEntity(),
    this.resultLifetimeSeconds,
    bool isTest = false,
    String relayId = '',
  }) : _isFree = isFree,
       _relayId = relayId,
       _isTest = isTest,
       _trainsOnData = privacy.trainsOnData,
       companyController = TextEditingController(text: privacy.company),
       privacyUrlController = TextEditingController(text: privacy.privacyUrl),
       retentionController = TextEditingController(text: privacy.retention),
       regionController = TextEditingController(text: privacy.region),
       _isEnabled = isEnabled,
       idController = TextEditingController(text: id),
       baseUrlController = TextEditingController(text: baseUrl),
       modelController = TextEditingController(text: model),
       dailyRequestsController = TextEditingController(text: dailyRequests),
       priceInController = TextEditingController(text: priceInPerMillion),
       priceOutController = TextEditingController(text: priceOutPerMillion),
       extraBodyController = TextEditingController(text: extraBody),
       keyController = TextEditingController();

  /// Adding one, rather than editing.
  final bool isNew;

  final int order;

  final String keyEnv;

  final bool hasKey;

  final TextEditingController idController;

  final TextEditingController baseUrlController;

  final TextEditingController modelController;

  final TextEditingController dailyRequestsController;

  final TextEditingController priceInController;

  final TextEditingController priceOutController;

  final TextEditingController extraBodyController;

  /// Empty keeps the current key.
  final TextEditingController keyController;

  /// The facts as they were, to tell whether users must be asked again.
  final ProviderPrivacyEntity privacy;

  final TextEditingController companyController;

  final TextEditingController privacyUrlController;

  final TextEditingController retentionController;

  final TextEditingController regionController;

  /// Kept as it was: the editor doesn't change it.
  final int? resultLifetimeSeconds;

  bool _isTest;

  ProviderEditorTabEnum _selectedTab = ProviderEditorTabEnum.general;

  ProviderEditorTabEnum get selectedTab => _selectedTab;

  set selectedTab(ProviderEditorTabEnum value) {
    _selectedTab = value;
    notifyListeners();
  }

  String _relayId;

  /// The relay; empty for every relay.
  String get relayId => _relayId;

  set relayId(String value) {
    _relayId = value;
    notifyListeners();
  }

  bool get isTest => _isTest;

  set isTest(bool value) {
    _isTest = value;
    notifyListeners();
  }

  bool? _trainsOnData;

  bool? get trainsOnData => _trainsOnData;

  set trainsOnData(bool? value) {
    _trainsOnData = value;
    notifyListeners();
  }

  bool _isFree;

  bool _isEnabled;

  bool _isSaving = false;

  ProviderFormErrorEnum? _error;

  bool get isFree => _isFree;

  set isFree(bool value) {
    _isFree = value;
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

  ProviderFormErrorEnum? get error => _error;

  set error(ProviderFormErrorEnum? value) {
    _error = value;
    notifyListeners();
  }

  @override
  void dispose() {
    idController.dispose();
    baseUrlController.dispose();
    modelController.dispose();
    dailyRequestsController.dispose();
    priceInController.dispose();
    priceOutController.dispose();
    extraBodyController.dispose();
    keyController.dispose();
    companyController.dispose();
    privacyUrlController.dispose();
    retentionController.dispose();
    regionController.dispose();
    super.dispose();
  }
}
