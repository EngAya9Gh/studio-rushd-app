import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';

void main() {
  final request = RequestOptions(path: '/test');

  DioException badResponse(
    int status,
    Object? data, {
    Map<String, List<String>> headers = const {},
  }) => DioException(
    requestOptions: request,
    type: DioExceptionType.badResponse,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: status,
      data: data,
      headers: Headers.fromMap(headers),
    ),
  );

  Map<String, Object?> errorBody(
    String code,
    int status, [
    Map<String, Object?> extra = const {},
  ]) => {
    'detail': 'for the website',
    'error': {
      'code': code,
      'status': status,
      'message': 'english text',
      ...extra,
    },
  };

  group('DioExceptionMapper.toFailure', () {
    test('maps timeouts and connection errors to NetworkFailure', () {
      for (final type in [
        DioExceptionType.connectionTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.transformTimeout,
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

    test('reads code, status and message from the error body', () {
      final failure = badResponse(
        401,
        errorBody('token_expired', 401),
      ).toFailure();
      expect(
        failure,
        const ApiFailure(
          code: ApiErrorCode.tokenExpired,
          rawCode: 'token_expired',
          statusCode: 401,
          message: 'english text',
        ),
      );
    });

    test('reads needed and balance of insufficient_credits', () {
      final failure = badResponse(
        402,
        errorBody('insufficient_credits', 402, {'needed': 30, 'balance': 12.5}),
      ).toFailure();
      expect(
        failure,
        isA<ApiFailure>()
            .having((f) => f.needed, 'needed', 30)
            .having((f) => f.balance, 'balance', 12.5),
      );
    });

    test('reads field errors of validation_failed', () {
      final failure = badResponse(
        422,
        errorBody('validation_failed', 422, {
          'fields': [
            {'field': 'password', 'message': 'Field required'},
            {'unexpected': true},
          ],
        }),
      ).toFailure();
      expect(
        failure,
        isA<ApiFailure>().having((f) => f.fieldErrors, 'fieldErrors', {
          'password': 'Field required',
        }),
      );
    });

    test(
      'reads retry_after from the body, else from the Retry-After header',
      () {
        final fromBody = badResponse(
          429,
          errorBody('rate_limited', 429, {'retry_after': 7}),
        ).toFailure();
        final fromHeader = badResponse(
          409,
          errorBody('request_in_progress', 409),
          headers: {
            'retry-after': ['2'],
          },
        ).toFailure();

        expect(
          fromBody,
          isA<ApiFailure>().having(
            (f) => f.retryAfter,
            'retryAfter',
            const Duration(seconds: 7),
          ),
        );
        expect(
          fromHeader,
          isA<ApiFailure>().having(
            (f) => f.retryAfter,
            'retryAfter',
            const Duration(seconds: 2),
          ),
        );
      },
    );

    test('reads min_version and ref', () {
      final upgrade = badResponse(
        426,
        errorBody('upgrade_required', 426, {'min_version': '1.1.0'}),
      ).toFailure();
      final server = badResponse(
        500,
        errorBody('server_error', 500, {'ref': 'a1b2c3d4'}),
      ).toFailure();

      expect(
        upgrade,
        isA<ApiFailure>().having((f) => f.minVersion, 'minVersion', '1.1.0'),
      );
      expect(server, isA<ApiFailure>().having((f) => f.ref, 'ref', 'a1b2c3d4'));
    });

    test('keeps a code it does not know as unknown, with the raw code', () {
      final failure = badResponse(
        418,
        errorBody('brand_new_code', 418),
      ).toFailure();
      expect(
        failure,
        isA<ApiFailure>()
            .having((f) => f.code, 'code', ApiErrorCode.unknown)
            .having((f) => f.rawCode, 'rawCode', 'brand_new_code'),
      );
    });

    test('handles a body that is not the API error shape', () {
      final failure = badResponse(502, '<html>Bad gateway</html>').toFailure();
      expect(
        failure,
        const ApiFailure(code: ApiErrorCode.unknown, statusCode: 502),
      );
    });
  });

  test('ApiErrorCode.endsSession covers the codes that need sign-in', () {
    final ending = ApiErrorCode.values.where((c) => c.endsSession).toSet();
    expect(ending, {
      ApiErrorCode.authRequired,
      ApiErrorCode.tokenInvalid,
      ApiErrorCode.sessionEnded,
      ApiErrorCode.refreshInvalid,
      ApiErrorCode.unauthorized,
      ApiErrorCode.accountDisabled,
      ApiErrorCode.accountPendingDeletion,
    });
  });
}
