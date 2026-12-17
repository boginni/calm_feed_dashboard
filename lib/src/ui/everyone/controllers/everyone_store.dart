import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/global_usage_entity.dart';

class EveryoneStore extends ChangeNotifier
    implements ValueListenable<EveryoneStoreState> {
  EveryoneStoreState _state = EveryoneStoreState.initial();

  EveryoneStoreState get state => _state;

  set state(EveryoneStoreState value) {
    _state = value;
    notifyListeners();
  }

  @override
  EveryoneStoreState get value => _state;
}

sealed class EveryoneStoreState {
  const EveryoneStoreState();

  factory EveryoneStoreState.initial() = EveryoneStoreInitialState;

  factory EveryoneStoreState.loading() = EveryoneStoreLoadingState;

  factory EveryoneStoreState.success(GlobalUsageEntity usage) =
      EveryoneStoreSuccessState;

  factory EveryoneStoreState.failure(Failure failure) =
      EveryoneStoreFailureState;
}

class EveryoneStoreInitialState extends EveryoneStoreState {
  const EveryoneStoreInitialState();
}

class EveryoneStoreLoadingState extends EveryoneStoreState {
  const EveryoneStoreLoadingState();
}

class EveryoneStoreSuccessState extends EveryoneStoreState {
  const EveryoneStoreSuccessState(this.usage);

  final GlobalUsageEntity usage;
}

class EveryoneStoreFailureState extends EveryoneStoreState {
  const EveryoneStoreFailureState(this.failure);

  final Failure failure;
}
