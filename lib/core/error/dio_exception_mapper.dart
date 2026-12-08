import 'package:dio/dio.dart';
import 'package:rushd_studio/core/error/failure.dart';

extension DioExceptionMapper on DioException {
  Failure toFailure() => switch (type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout ||
    DioExceptionType.connectionError => const NetworkFailure(),
    DioExceptionType.cancel => const CancelledFailure(),
    DioExceptionType.badResponse => _fromResponse(response),
    DioExceptionType.badCertificate ||
    DioExceptionType.unknown => const UnknownFailure(),
  };
}

Failure _fromResponse(Response<dynamic>? response) {
  final data = response?.data;
  final message = switch (data) {
    {'message': final String text} when text.isNotEmpty => text,
    _ => null,
  };

  return switch (response?.statusCode) {
    401 => UnauthorizedFailure(message: message),
    422 => ValidationFailure(message: message, errors: _fieldErrors(data)),
    final status => ServerFailure(message: message, statusCode: status),
  };
}

Map<String, List<String>> _fieldErrors(Object? data) {
  if (data case {'errors': final Map<String, dynamic> errors}) {
    return {
      for (final MapEntry(:key, :value) in errors.entries)
        key: switch (value) {
          final List<dynamic> list => list.map((e) => '$e').toList(),
          final Object other => ['$other'],
          null => const [],
        },
    };
  }
  return const {};
}
