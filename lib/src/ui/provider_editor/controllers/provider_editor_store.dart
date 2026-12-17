import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import 'provider_form_store.dart';

class ProviderEditorStore extends ChangeNotifier
    implements ValueListenable<ProviderEditorStoreState> {
  ProviderEditorStoreState _state = ProviderEditorStoreState.initial();

  ProviderEditorStoreState get state => _state;

  /// Disposes the form it replaces.
  set state(ProviderEditorStoreState value) {
    final previousState = _state;

    _state = value;
    notifyListeners();

    if (previousState is ProviderEditorStoreSuccessState) {
      previousState.form.dispose();
    }
  }

  @override
  ProviderEditorStoreState get value => _state;

  @override
  void dispose() {
    final currentState = _state;

    if (currentState is ProviderEditorStoreSuccessState) {
      currentState.form.dispose();
    }

    super.dispose();
  }
}

sealed class ProviderEditorStoreState {
  const ProviderEditorStoreState();

  factory ProviderEditorStoreState.initial() = ProviderEditorStoreInitialState;

  factory ProviderEditorStoreState.loading() = ProviderEditorStoreLoadingState;

  factory ProviderEditorStoreState.success({
    required ProviderFormStore form,
    required List<RelayServerEntity> relays,
    required List<String> takenIds,
  }) = ProviderEditorStoreSuccessState;

  factory ProviderEditorStoreState.failure(Failure failure) =
      ProviderEditorStoreFailureState;
}

class ProviderEditorStoreInitialState extends ProviderEditorStoreState {
  const ProviderEditorStoreInitialState();
}

class ProviderEditorStoreLoadingState extends ProviderEditorStoreState {
  const ProviderEditorStoreLoadingState();
}

class ProviderEditorStoreSuccessState extends ProviderEditorStoreState {
  const ProviderEditorStoreSuccessState({
    required this.form,
    required this.relays,
    required this.takenIds,
  });

  final ProviderFormStore form;

  /// Which relays may use it.
  final List<RelayServerEntity> relays;

  /// The other APIs' ids, which a new one can't take.
  final List<String> takenIds;
}

class ProviderEditorStoreFailureState extends ProviderEditorStoreState {
  const ProviderEditorStoreFailureState(this.failure);

  final Failure failure;
}
