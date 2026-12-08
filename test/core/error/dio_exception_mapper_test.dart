import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';

void main() {
  final request = RequestOptions(path: '/test');

  DioException badResponse(int status, [Object? data]) => DioException(
    requestOptions: request,
    type: DioExceptionType.badResponse,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: status,
      data: data,
    ),
  );

  group('DioExceptionMapper.toFailure', () {
    test('maps timeouts and connection errors to NetworkFailure', () {
      for (final type in [
        DioExceptionType.connectionTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.connectionError,
      ]) {
        final failure = DioException(
          requestOptions: request,
          type: type,
        ).toFailure();
        expect(failure, const NetworkFailure(), reason: '$type');
      }
    });

    test('maps cancel to CancelledFailure', () {
      final failure = DioException.requestCancelled(
        requestOptions: request,
        reason: null,
      ).toFailure();
      expect(failure, const CancelledFailure());
    });

    test('maps 401 to UnauthorizedFailure with the server message', () {
      final failure = badResponse(401, {
        'message': 'Token expired',
      }).toFailure();
      expect(failure, const UnauthorizedFailure(message: 'Token expired'));
    });

    test('maps 422 to ValidationFailure with field errors', () {
      final failure = badResponse(422, {
        'message': 'Invalid data',
        'errors': {
          'email': ['required', 'invalid'],
          'name': 'too short',
        },
      }).toFailure();

      expect(
        failure,
        const ValidationFailure(
          message: 'Invalid data',
          errors: {
            'email': ['required', 'invalid'],
            'name': ['too short'],
          },
        ),
      );
    });

    test('maps other statuses to ServerFailure and ignores non-map bodies', () {
      final failure = badResponse(500, '<html>oops</html>').toFailure();
      expect(failure, const ServerFailure(statusCode: 500));
    });
  });
}
