import 'package:flutter/foundation.dart';

class SplashStore extends ChangeNotifier
    implements ValueListenable<SplashStoreState> {
  SplashStoreState _state = SplashStoreState.initial();

  SplashStoreState get state => _state;

  set state(SplashStoreState value) {
    _state = value;
    notifyListeners();
  }

  @override
  SplashStoreState get value => _state;
}

sealed class SplashStoreState {
  const SplashStoreState();

  factory SplashStoreState.initial() = SplashStoreInitialState;

  factory SplashStoreState.loading() = SplashStoreLoadingState;

  factory SplashStoreState.success({required bool isSignedIn}) =
      SplashStoreSuccessState;
}

class SplashStoreInitialState extends SplashStoreState {
  const SplashStoreInitialState();
}

class SplashStoreLoadingState extends SplashStoreState {
  const SplashStoreLoadingState();
}

class SplashStoreSuccessState extends SplashStoreState {
  const SplashStoreSuccessState({required this.isSignedIn});

  final bool isSignedIn;
}
