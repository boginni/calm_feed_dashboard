import 'package:flutter/services.dart';

/// The system clipboard.
class ClipboardDatasource {
  const ClipboardDatasource();

  Future<void> copyText(String text) {
    return Clipboard.setData(ClipboardData(text: text));
  }
}
