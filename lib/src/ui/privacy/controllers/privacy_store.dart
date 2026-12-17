import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/privacy_choices_entity.dart';

class PrivacyStore extends ChangeNotifier
    implements ValueListenable<PrivacyStoreState> {
  PrivacyStoreState _state = PrivacyStoreState.initial();

  bool _isSaving = false;

  Set<String> _expandedProviderIds = const {};

  PrivacyStoreState get state => _state;

  set state(PrivacyStoreState value) {
    _state = value;
    notifyListeners();
  }

  /// A choice is being saved.
  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  /// The AI providers whose details are open.
  Set<String> get expandedProviderIds => _expandedProviderIds;

  set expandedProviderIds(Set<String> value) {
    _expandedProviderIds = value;
    notifyListeners();
  }

  @override
  PrivacyStoreState get value => _state;
}

sealed class PrivacyStoreState {
  const PrivacyStoreState();

  factory PrivacyStoreState.initial() = PrivacyStoreInitialState;

  factory PrivacyStoreState.loading() = PrivacyStoreLoadingState;

  /// Signed in, but the extension hasn't used the relay with this account yet.
  factory PrivacyStoreState.empty() = PrivacyStoreEmptyState;

  factory PrivacyStoreState.success(PrivacyChoicesEntity choices) =
      PrivacyStoreSuccessState;

  factory PrivacyStoreState.failure(Failure failure) = PrivacyStoreFailureState;
}

class PrivacyStoreInitialState extends PrivacyStoreState {
  const PrivacyStoreInitialState();
}

class PrivacyStoreLoadingState extends PrivacyStoreState {
  const PrivacyStoreLoadingState();
}

class PrivacyStoreEmptyState extends PrivacyStoreState {
  const PrivacyStoreEmptyState();
}

class PrivacyStoreSuccessState extends PrivacyStoreState {
  const PrivacyStoreSuccessState(this.choices);

  final PrivacyChoicesEntity choices;
}

class PrivacyStoreFailureState extends PrivacyStoreState {
  const PrivacyStoreFailureState(this.failure);

  final Failure failure;
}
