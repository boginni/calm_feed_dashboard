import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/admin_dashboard_entity.dart';
import '../dto/entities/provider_config_entity.dart';
import '../dto/entities/relay_server_entity.dart';
import '../dto/params/host_params_entity.dart';
import '../dto/entities/usage_settings_entity.dart';
import '../dto/params/user_access_params_entity.dart';

abstract interface class AdminRepository {
  Future<Result<bool>> isAdmin();

  Future<Result<AdminDashboardEntity>> loadDashboard();

  Future<Result<void>> saveUserAccess(UserAccessParamsEntity params);

  /// What every user without their own settings may use.
  Future<Result<void>> saveUsageSettings(UsageSettingsEntity settings);

  /// Adds or changes an API; the relay picks it up within a minute.
  Future<Result<void>> saveProvider(ProviderConfigEntity provider);

  /// Stores an API's key, which nobody can read back.
  Future<Result<void>> saveProviderKey(String providerId, String apiKey);

  /// Removes an API and its key.
  Future<Result<void>> deleteProvider(String providerId);

  Future<Result<void>> saveHost(HostParamsEntity params);

  Future<Result<void>> deleteHost(String hostId);

  /// Adds a relay server or changes its name and address.
  Future<Result<void>> saveRelay(RelayServerEntity relay);

  /// Forgets a relay server; a running one lists itself again within a minute.
  Future<Result<void>> deleteRelay(String relayId);

  /// Sends every extension to this address (`config/relay`).
  Future<Result<void>> pointUsersToRelay(String relayUrl);
}
