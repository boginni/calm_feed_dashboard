import 'package:error_handler_with_result/error_handler_with_result.dart';

/// Clears usage, for testing; tools/demo_data.py fills it with fake data.
abstract interface class TestDataRepository {
  /// Deletes the signed-in user's daily usage and their fake devices.
  Future<Result<void>> clearMyUsage();

  /// Deletes everyone's daily totals (`stats`), shown on "Everyone".
  Future<Result<void>> clearEveryonesUsage();
}
