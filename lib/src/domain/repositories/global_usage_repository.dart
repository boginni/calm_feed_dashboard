import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/global_usage_entity.dart';

abstract interface class GlobalUsageRepository {
  Future<Result<GlobalUsageEntity>> loadGlobalUsage();
}
