import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/session/auth_tokens.dart';
import 'package:rushd_studio/core/session/session_manager.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_token_storage.dart';

void main() {
  final now = DateTime.utc(2026, 12, 8, 10);

  late FakeTokenStorage storage;
  late ApiEvents events;
  late FakeHttpAdapter adapter;
  late SessionManager session;

  AuthTokens tokensExpiringIn(Duration d) => AuthTokens(
    accessToken: 'old-access',
    refreshToken: 'old-refresh',
    accessTokenExpiresAt: now.add(d),
  );

  void build(FutureOr<StubResponse> Function(RequestOptions) handler) {
    adapter = FakeHttpAdapter(handler);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/api/v1'))
      ..httpClientAdapter = adapter;
    session = SessionManager(storage, dio, events, now: () => now);
  }

  const signInAnswer = {
    'token': 'new-access',
    'token_type': 'Bearer',
    'expires_in': 3600,
    'refresh_token': 'new-refresh',
  };

  setUp(() {
    storage = FakeTokenStorage();
    events = ApiEvents();
  });

  test('returns the stored token while it is far from expiry', () async {
    storage.tokens = tokensExpiringIn(const Duration(minutes: 30));
    build((_) => throw StateError('no request expected'));

    expect(await session.accessToken(), 'old-access');
    expect(adapter.requests, isEmpty);
  });

  test(
    'refreshes a token that ends within the margin, and stores both new tokens',
    () async {
      storage.tokens = tokensExpiringIn(const Duration(seconds: 30));
      build((_) => const StubResponse(200, signInAnswer));

      expect(await session.accessToken(), 'new-access');
      expect(adapter.requests.single.path, SessionManager.refreshPath);
      expect(adapter.requests.single.data, {'refresh_token': 'old-refresh'});
      expect(storage.tokens?.refreshToken, 'new-refresh');
      expect(
        storage.tokens?.accessTokenExpiresAt,
        now.add(const Duration(hours: 1)),
      );
    },
  );

  test('callers during a refresh share one request', () async {
    storage.tokens = tokensExpiringIn(Duration.zero);
    final gate = Completer<StubResponse>();
    build((_) => gate.future);

    final calls = [session.refresh(), session.refresh(), session.accessToken()];
    gate.complete(const StubResponse(200, signInAnswer));

    expect(await Future.wait(calls), [
      'new-access',
      'new-access',
      'new-access',
    ]);
    expect(adapter.requests, hasLength(1));
  });

  test('ends the session when the refresh token is refused', () async {
    storage.tokens = tokensExpiringIn(Duration.zero);
    build((_) => StubResponse.error(401, 'session_ended'));
    final emitted = expectLater(
      events.stream,
      emits(const SessionEnded(ApiErrorCode.sessionEnded)),
    );

    await expectLater(session.refresh(), throwsA(isA<SessionEndedException>()));
    expect(storage.tokens, isNull);
    await emitted;
  });

  test('keeps the tokens when the server cannot be reached', () async {
    storage.tokens = tokensExpiringIn(Duration.zero);
    build(
      (options) => throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      ),
    );

    await expectLater(session.refresh(), throwsA(isA<DioException>()));
    expect(storage.tokens, isNotNull);
  });

  test('start() stores the tokens of a sign-in answer', () async {
    build((_) => throw StateError('no request expected'));

    await session.start(signInAnswer);

    expect(await session.isSignedIn, isTrue);
    expect(await session.accessToken(), 'new-access');
  });
}
