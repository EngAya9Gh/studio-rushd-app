import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';
import 'package:rushd_studio/core/network/interceptors/request_in_progress_interceptor.dart';
import 'package:rushd_studio/core/session/auth_tokens.dart';
import 'package:rushd_studio/core/session/session_manager.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_token_storage.dart';

void main() {
  final now = DateTime.utc(2026, 12, 8, 10);
  const signInAnswer = {
    'token': 'new-access',
    'expires_in': 3600,
    'refresh_token': 'new-refresh',
  };

  late FakeTokenStorage storage;
  late ApiEvents events;
  late FakeHttpAdapter api;
  late FakeHttpAdapter refresh;
  late Dio dio;

  void build({
    required FutureOr<StubResponse> Function(RequestOptions) onApi,
    FutureOr<StubResponse> Function(RequestOptions)? onRefresh,
  }) {
    refresh = FakeHttpAdapter(
      onRefresh ?? (_) => const StubResponse(200, signInAnswer),
    );
    api = FakeHttpAdapter(onApi);
    final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.test/api/v1'))
      ..httpClientAdapter = refresh;
    final session = SessionManager(storage, refreshDio, events, now: () => now);

    dio = Dio(BaseOptions(baseUrl: 'https://api.test/api/v1'))
      ..httpClientAdapter = api;
    dio.interceptors.addAll([
      AuthInterceptor(session, retry: dio.fetch),
      RequestInProgressInterceptor(retry: dio.fetch, wait: (_) async {}),
    ]);
  }

  setUp(() {
    events = ApiEvents();
    storage = FakeTokenStorage(
      AuthTokens(
        accessToken: 'old-access',
        refreshToken: 'old-refresh',
        accessTokenExpiresAt: now.add(const Duration(minutes: 30)),
      ),
    );
  });

  String? authHeader(RequestOptions options) =>
      options.headers['Authorization'] as String?;
  Iterable<Object?> sent(String header) =>
      api.sentHeaders.map((headers) => headers[header]);

  test('sends the access token under /api/v1', () async {
    build(onApi: (_) => const StubResponse(200, {'ok': true}));

    await dio.get<dynamic>('/home');

    expect(api.requests.single.uri.toString(), 'https://api.test/api/v1/home');
    expect(authHeader(api.requests.single), 'Bearer old-access');
  });

  test('public endpoints go without a token', () async {
    build(onApi: (_) => const StubResponse(200, {'ok': true}));

    await dio.get<dynamic>(
      '/app/config',
      options: Options(extra: AuthInterceptor.public),
    );

    expect(authHeader(api.requests.single), isNull);
  });

  test(
    'on token_expired: refreshes, then repeats the request once with the new token',
    () async {
      build(
        onApi: (options) => authHeader(options) == 'Bearer new-access'
            ? const StubResponse(200, {'ok': true})
            : StubResponse.error(401, 'token_expired'),
      );

      final response = await dio.get<dynamic>('/home');

      expect(response.data, {'ok': true});
      expect(refresh.requests, hasLength(1));
      expect(sent('Authorization'), [
        'Bearer old-access',
        'Bearer new-access',
      ]);
    },
  );

  test('does not loop when the repeated request expires again', () async {
    build(onApi: (_) => StubResponse.error(401, 'token_expired'));

    await expectLater(dio.get<dynamic>('/home'), throwsA(isA<DioException>()));
    expect(api.requests, hasLength(2));
    expect(refresh.requests, hasLength(1));
  });

  test('on session_ended: clears the tokens and announces it', () async {
    build(onApi: (_) => StubResponse.error(401, 'session_ended'));
    final emitted = expectLater(
      events.stream,
      emits(const SessionEnded(ApiErrorCode.sessionEnded)),
    );

    await expectLater(dio.get<dynamic>('/home'), throwsA(isA<DioException>()));
    expect(storage.tokens, isNull);
    await emitted;
  });

  test(
    'on request_in_progress: sends the same request again with the same key',
    () async {
      var calls = 0;
      build(
        onApi: (_) => ++calls < 3
            ? StubResponse.error(409, 'request_in_progress')
            : const StubResponse(200, {'ok': true}),
      );

      final response = await dio.post<dynamic>(
        '/presentations',
        options: Options(headers: {'Idempotency-Key': 'key-1'}),
      );

      expect(response.data, {'ok': true});
      expect(sent('Idempotency-Key'), [
        'key-1',
        'key-1',
        'key-1',
      ]);
    },
  );
}
