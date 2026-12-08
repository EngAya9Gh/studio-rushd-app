import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';

void main() {
  group('guard', () {
    test('returns Ok with the value on success', () async {
      expect(await guard(() async => 42), const Ok(42));
    });

    test('returns Err with a mapped failure on DioException', () async {
      final result = await guard<int>(
        () => throw DioException.connectionError(
          requestOptions: RequestOptions(path: '/'),
          reason: 'offline',
        ),
      );
      expect(result, const Err<int>(NetworkFailure()));
    });

    test('returns Err(UnknownFailure) on any other error', () async {
      final result = await guard<int>(() => throw const FormatException());
      expect(result, const Err<int>(UnknownFailure()));
    });
  });

  test('fold calls the matching branch', () {
    const Result<int> ok = Ok(1);
    const Result<int> err = Err(NetworkFailure());

    expect(ok.fold(onOk: (v) => 'ok $v', onErr: (_) => 'err'), 'ok 1');
    expect(err.fold(onOk: (v) => 'ok $v', onErr: (_) => 'err'), 'err');
  });
}
