import 'package:dio/dio.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/failure.dart';

extension DioExceptionMapper on DioException {
  Failure toFailure() => switch (type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout ||
    DioExceptionType.connectionError => const NetworkFailure(),
    DioExceptionType.cancel => const CancelledFailure(),
    DioExceptionType.badResponse => _apiFailure(response),
    DioExceptionType.badCertificate ||
    DioExceptionType.unknown => const UnknownFailure(),
  };
}

ApiFailure _apiFailure(Response<dynamic>? response) {
  // A proxy can answer with HTML: then there is no error object at all.
  final error = switch (response?.data) {
    {'error': final Map<String, dynamic> error} => error,
    _ => const <String, dynamic>{},
  };
  final rawCode = _string(error['code']);

  return ApiFailure(
    code: ApiErrorCode.fromWire(rawCode),
    rawCode: rawCode,
    statusCode: response?.statusCode,
    message: _string(error['message']),
    fieldErrors: _fieldErrors(error['fields']),
    needed: _num(error['needed']),
    balance: _num(error['balance']),
    retryAfter: _retryAfter(
      error['retry_after'],
      response?.headers.value('retry-after'),
    ),
    minVersion: _string(error['min_version']),
    ref: _string(error['ref']),
  );
}

String? _string(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

num? _num(Object? value) => value is num ? value : null;

Map<String, String> _fieldErrors(Object? fields) => {
  if (fields is List)
    for (final item in fields)
      if (item case {
        'field': final String field,
        'message': final String message,
      })
        field: message,
};

Duration? _retryAfter(Object? fromBody, String? fromHeader) {
  final seconds = fromBody is num ? fromBody : num.tryParse(fromHeader ?? '');
  return seconds == null
      ? null
      : Duration(milliseconds: (seconds * 1000).round());
}
