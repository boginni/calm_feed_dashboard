import 'package:error_handler_with_result/error_handler_with_result.dart';

abstract interface class ClipboardRepository {
  Future<Result<void>> copyText(String text);
}
