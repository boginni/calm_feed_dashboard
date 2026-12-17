import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/repositories/clipboard_repository.dart';
import '../datasources/clipboard_datasource.dart';

class ClipboardRepositoryImpl implements ClipboardRepository {
  const ClipboardRepositoryImpl(this.clipboard);

  final ClipboardDatasource clipboard;

  @override
  Future<Result<void>> copyText(String text) async {
    try {
      await clipboard.copyText(text);

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
