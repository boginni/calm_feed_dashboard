import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/own_ai_hosts_entity.dart';

class AiHostsStore extends ChangeNotifier
    implements ValueListenable<AiHostsStoreState> {
  AiHostsStoreState _state = AiHostsStoreState.initial();

  bool _isSaving = false;

  AiHostsStoreState get state => _state;

  set state(AiHostsStoreState value) {
    _state = value;
    notifyListeners();
  }

  /// A host is being put in or taken out of the infrastructure.
  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  @override
  AiHostsStoreState get value => _state;
}

sealed class AiHostsStoreState {
  const AiHostsStoreState();

  factory AiHostsStoreState.initial() = AiHostsStoreInitialState;

  factory AiHostsStoreState.loading() = AiHostsStoreLoadingState;

  factory AiHostsStoreState.success(OwnAiHostsEntity ownHosts) =
      AiHostsStoreSuccessState;

  factory AiHostsStoreState.failure(Failure failure) = AiHostsStoreFailureState;
}

class AiHostsStoreInitialState extends AiHostsStoreState {
  const AiHostsStoreInitialState();
}

class AiHostsStoreLoadingState extends AiHostsStoreState {
  const AiHostsStoreLoadingState();
}

class AiHostsStoreSuccessState extends AiHostsStoreState {
  const AiHostsStoreSuccessState(this.ownHosts);

  final OwnAiHostsEntity ownHosts;
}

class AiHostsStoreFailureState extends AiHostsStoreState {
  const AiHostsStoreFailureState(this.failure);

  final Failure failure;
}
