import 'package:dio/dio.dart';

import '../architecture/data_failures.dart';

/// Gives every request its timeouts, and turns Dio's errors into failures.
class DioFailureListener extends Interceptor {
  DioFailureListener({
    this.connectTimeout = const Duration(seconds: 10),
    this.receiveTimeout = const Duration(seconds: 20),
  });

  final Duration connectTimeout;

  final Duration receiveTimeout;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    super.onRequest(
      options.copyWith(
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        sendTimeout: connectTimeout,
      ),
      handler,
    );
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    const timeouts = [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
    ];

    if (timeouts.contains(err.type)) {
      return handler.next(
        DioTimeoutFailure(
          requestOptions: err.requestOptions,
          response: err.response,
          stackTrace: err.stackTrace,
        ),
      );
    }

    handler.next(
      DioClientServerFailure(
        requestOptions: err.requestOptions,
        response: err.response,
        stackTrace: err.stackTrace,
      ),
    );
  }
}
