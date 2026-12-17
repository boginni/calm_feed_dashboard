import 'package:error_handler_with_result/error_handler_with_result.dart';

/// The page needs a signed-in user and there is none.
class SignedOutFailure extends Failure {
  const SignedOutFailure([super.stackTrace = StackTrace.empty]);

  @override
  bool get isFatal => false;
}

/// The admin page was opened by someone who isn't an admin.
class NotAdminFailure extends Failure {
  const NotAdminFailure([super.stackTrace = StackTrace.empty]);

  @override
  bool get isFatal => false;
}

/// A page was opened with an id that is missing, malformed or names nothing.
class InvalidRouteParamsFailure extends Failure {
  const InvalidRouteParamsFailure([super.stackTrace = StackTrace.empty]);

  @override
  bool get isFatal => false;
}
