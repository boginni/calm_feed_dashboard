import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import 'host_form_store.dart';

class HostEditorStore extends ChangeNotifier
    implements ValueListenable<HostEditorStoreState> {
  HostEditorStoreState _state = HostEditorStoreState.initial();

  HostEditorStoreState get state => _state;

  /// Disposes the form it replaces.
  set state(HostEditorStoreState value) {
    final previousState = _state;

    _state = value;
    notifyListeners();

    if (previousState is HostEditorStoreSuccessState) {
      previousState.form.dispose();
    }
  }

  @override
  HostEditorStoreState get value => _state;

  @override
  void dispose() {
    final currentState = _state;

    if (currentState is HostEditorStoreSuccessState) {
      currentState.form.dispose();
    }

    super.dispose();
  }
}

sealed class HostEditorStoreState {
  const HostEditorStoreState();

  factory HostEditorStoreState.initial() = HostEditorStoreInitialState;

  factory HostEditorStoreState.loading() = HostEditorStoreLoadingState;

  factory HostEditorStoreState.success({
    required HostFormStore form,
    required List<UserProfileEntity> users,
    required List<RelayServerEntity> relays,
  }) = HostEditorStoreSuccessState;

  factory HostEditorStoreState.failure(Failure failure) =
      HostEditorStoreFailureState;
}

class HostEditorStoreInitialState extends HostEditorStoreState {
  const HostEditorStoreInitialState();
}

class HostEditorStoreLoadingState extends HostEditorStoreState {
  const HostEditorStoreLoadingState();
}

class HostEditorStoreSuccessState extends HostEditorStoreState {
  const HostEditorStoreSuccessState({
    required this.form,
    required this.users,
    required this.relays,
  });

  final HostFormStore form;

  /// Who can own it.
  final List<UserProfileEntity> users;

  /// Which relay it may connect to.
  final List<RelayServerEntity> relays;
}

class HostEditorStoreFailureState extends HostEditorStoreState {
  const HostEditorStoreFailureState(this.failure);

  final Failure failure;
}
