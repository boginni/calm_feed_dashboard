import 'package:feature_auth_settings/feature_auth_settings.dart';
import 'package:flutter/foundation.dart';

class SettingsStore extends ChangeNotifier {
  SettingsStore();

  final account = AccountSettingsStore();

  @override
  void dispose() {
    account.dispose();
    super.dispose();
  }
}
