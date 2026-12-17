import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';

import '../../../domain/dto/entities/admin_dashboard_entity.dart';
import 'user_access_store.dart';

class AdminStore extends ChangeNotifier
    implements ValueListenable<AdminStoreState> {
  AdminStoreState _state = AdminStoreState.initial();

  UserAccessStore? _editedAccess;

  AdminStoreState get state => _state;

  set state(AdminStoreState value) {
    _state = value;
    notifyListeners();
  }

  /// The user whose access is being changed, while the dialog is open.
  UserAccessStore? get editedAccess => _editedAccess;

  set editedAccess(UserAccessStore? value) {
    _editedAccess?.dispose();
    _editedAccess = value;
    notifyListeners();
  }

  @override
  AdminStoreState get value => _state;

  @override
  void dispose() {
    _editedAccess?.dispose();
    super.dispose();
  }
}

sealed class AdminStoreState {
  const AdminStoreState();

  factory AdminStoreState.initial() = AdminStoreInitialState;

  factory AdminStoreState.loading() = AdminStoreLoadingState;

  factory AdminStoreState.success(AdminDashboardEntity dashboard) =
      AdminStoreSuccessState;

  factory AdminStoreState.failure(Failure failure) = AdminStoreFailureState;
}

class AdminStoreInitialState extends AdminStoreState {
  const AdminStoreInitialState();
}

class AdminStoreLoadingState extends AdminStoreState {
  const AdminStoreLoadingState();
}

class AdminStoreSuccessState extends AdminStoreState {
  const AdminStoreSuccessState(this.dashboard);

  final AdminDashboardEntity dashboard;
}

class AdminStoreFailureState extends AdminStoreState {
  const AdminStoreFailureState(this.failure);

  final Failure failure;
}
