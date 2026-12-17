import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import 'relay_form_store.dart';

class RelayEditorStore extends ChangeNotifier
    implements ValueListenable<RelayEditorStoreState> {
  RelayEditorStoreState _state = RelayEditorStoreState.initial();

  RelayEditorStoreState get state => _state;

  /// Disposes the form it replaces.
  set state(RelayEditorStoreState value) {
    final previousState = _state;

    _state = value;
    notifyListeners();

    if (previousState is RelayEditorStoreSuccessState) {
      previousState.form.dispose();
    }
  }

  @override
  RelayEditorStoreState get value => _state;

  @override
  void dispose() {
    final currentState = _state;

    if (currentState is RelayEditorStoreSuccessState) {
      currentState.form.dispose();
    }

    super.dispose();
  }
}

sealed class RelayEditorStoreState {
  const RelayEditorStoreState();

  factory RelayEditorStoreState.initial() = RelayEditorStoreInitialState;

  factory RelayEditorStoreState.loading() = RelayEditorStoreLoadingState;

  factory RelayEditorStoreState.success({
    required RelayFormStore form,
    required List<String> takenIds,
  }) = RelayEditorStoreSuccessState;

  factory RelayEditorStoreState.failure(Failure failure) =
      RelayEditorStoreFailureState;
}

class RelayEditorStoreInitialState extends RelayEditorStoreState {
  const RelayEditorStoreInitialState();
}

class RelayEditorStoreLoadingState extends RelayEditorStoreState {
  const RelayEditorStoreLoadingState();
}

class RelayEditorStoreSuccessState extends RelayEditorStoreState {
  const RelayEditorStoreSuccessState({
    required this.form,
    required this.takenIds,
  });

  final RelayFormStore form;

  /// The other relays' ids, which a new one can't take.
  final List<String> takenIds;
}

class RelayEditorStoreFailureState extends RelayEditorStoreState {
  const RelayEditorStoreFailureState(this.failure);

  final Failure failure;
}
