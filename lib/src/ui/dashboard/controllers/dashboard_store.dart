import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/user_dashboard_entity.dart';

class DashboardStore extends ChangeNotifier
    implements ValueListenable<DashboardStoreState> {
  DashboardStoreState _state = DashboardStoreState.initial();

  bool _isSaving = false;

  DashboardStoreState get state => _state;

  set state(DashboardStoreState value) {
    _state = value;
    notifyListeners();
  }

  /// A change of sources or devices is being saved.
  bool get isSaving => _isSaving;

  set isSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  @override
  DashboardStoreState get value => _state;
}

sealed class DashboardStoreState {
  const DashboardStoreState();

  factory DashboardStoreState.initial() = DashboardStoreInitialState;

  factory DashboardStoreState.loading() = DashboardStoreLoadingState;

  /// Signed in, but the extension hasn't used the relay with this account yet.
  factory DashboardStoreState.empty() = DashboardStoreEmptyState;

  factory DashboardStoreState.success(UserDashboardEntity dashboard) =
      DashboardStoreSuccessState;

  factory DashboardStoreState.failure(Failure failure) =
      DashboardStoreFailureState;
}

class DashboardStoreInitialState extends DashboardStoreState {
  const DashboardStoreInitialState();
}

class DashboardStoreLoadingState extends DashboardStoreState {
  const DashboardStoreLoadingState();
}

class DashboardStoreEmptyState extends DashboardStoreState {
  const DashboardStoreEmptyState();
}

class DashboardStoreSuccessState extends DashboardStoreState {
  const DashboardStoreSuccessState(this.dashboard);

  final UserDashboardEntity dashboard;
}

class DashboardStoreFailureState extends DashboardStoreState {
  const DashboardStoreFailureState(this.failure);

  final Failure failure;
}
