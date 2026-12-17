import 'package:flutter/foundation.dart';

import 'test_data_action_enum.dart';

/// The test data section: what is being cleared, and what was.
class TestDataStore extends ChangeNotifier {
  TestDataActionEnum? _runningAction;

  TestDataActionEnum? _clearedAction;

  bool _hasFailed = false;

  /// Null when nothing is being cleared.
  TestDataActionEnum? get runningAction => _runningAction;

  set runningAction(TestDataActionEnum? value) {
    _runningAction = value;
    notifyListeners();
  }

  /// The last one cleared, for its confirmation line.
  TestDataActionEnum? get clearedAction => _clearedAction;

  set clearedAction(TestDataActionEnum? value) {
    _clearedAction = value;
    notifyListeners();
  }

  bool get hasFailed => _hasFailed;

  set hasFailed(bool value) {
    _hasFailed = value;
    notifyListeners();
  }
}
