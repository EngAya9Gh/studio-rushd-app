import 'package:dio/dio.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/session/session_manager.dart';

/// Sends a request again through the full Dio pipeline.
typedef RetryRequest = Future<Response<dynamic>> Function(RequestOptions);

/// Adds `Authorization: Bearer <token>` and keeps the session alive:
/// - refreshes the token shortly before it ends;
/// - on 401 `token_expired`, refreshes and repeats the request once;
/// - on an answer that ends the session, clears the tokens so the app shows
///   sign-in.
///
/// Endpoints marked **public** in the API (sign-in, register, refresh,
/// forgot, app config) opt out: `Options(extra: AuthInterceptor.public)`.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._session, {required RetryRequest retry})
    : _retry = retry;

  static const Map<String, dynamic> public = {_publicKey: true};
  static const _publicKey = 'publicEndpoint';
  static const _retriedKey = 'retriedAfterRefresh';

  final SessionManager _session;
  final RetryRequest _retry;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[_publicKey] == true) {
      handler.next(options);
      return;
    }
    try {
      final token = await _session.accessToken();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
      handler.next(options);
    } on SessionEndedException {
      // Signed out meanwhile: the server answers 401 and the caller gets it.
      handler.next(options);
    } on DioException catch (e) {
      // The refresh couldn't reach the server.
      handler.reject(e);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final failure = err.toFailure();
    if (options.extra[_publicKey] == true || failure is! ApiFailure) {
      handler.next(err);
      return;
    }

    if (failure.code == ApiErrorCode.tokenExpired &&
        options.extra[_retriedKey] != true) {
      try {
        await _session.refresh();
        options.extra[_retriedKey] = true;
        handler.resolve(await _retry(options));
      } on SessionEndedException {
        handler.next(err);
      } on DioException catch (e) {
        handler.reject(e);
      }
      return;
    }

    if (failure.code.endsSession) await _session.end(failure.code);
    handler.next(err);
  }
}
