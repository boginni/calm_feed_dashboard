import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/user_dashboard_entity.dart';

abstract interface class DashboardRepository {
  /// The signed-in user's dashboard; null before the extension has used the relay with this account.
  Future<Result<UserDashboardEntity?>> loadDashboard();

  Future<Result<void>> forgetDevice(String deviceId);
}
