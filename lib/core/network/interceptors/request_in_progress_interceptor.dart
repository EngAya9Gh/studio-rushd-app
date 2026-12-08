import 'package:dio/dio.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';

/// 409 `request_in_progress`: the server is still running the first request
/// with this `Idempotency-Key`. Wait `Retry-After` (2 s), then send it again
/// with the same key, so the user gets the first request's answer.
class RequestInProgressInterceptor extends Interceptor {
  RequestInProgressInterceptor({
    required RetryRequest retry,
    this.maxRetries = 5,
    Future<void> Function(Duration) wait = Future<void>.delayed,
  }) : _retry = retry,
       _wait = wait;

  static const _attemptKey = 'requestInProgressAttempt';
  static const _defaultWait = Duration(seconds: 2);

  final int maxRetries;
  final RetryRequest _retry;
  final Future<void> Function(Duration) _wait;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = options.extra[_attemptKey] as int? ?? 0;
    final failure = err.toFailure();

    if (failure is! ApiFailure ||
        failure.code != ApiErrorCode.requestInProgress ||
        attempt >= maxRetries) {
      handler.next(err);
      return;
    }

    await _wait(failure.retryAfter ?? _defaultWait);
    options.extra[_attemptKey] = attempt + 1;
    try {
      handler.resolve(await _retry(options));
    } on DioException catch (e) {
      handler.reject(e);
    }
  }
}
