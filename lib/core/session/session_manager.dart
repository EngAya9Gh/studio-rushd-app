import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/network/dio_factory.dart';
import 'package:rushd_studio/core/session/auth_tokens.dart';
import 'package:rushd_studio/core/session/token_storage.dart';

/// The session is over: the user has to sign in again.
class SessionEndedException implements Exception {
  const SessionEndedException(this.reason);

  final ApiErrorCode reason;

  @override
  String toString() => 'SessionEndedException(${reason.wire})';
}

/// Owns the tokens and follows the API's session rules: refresh shortly
/// before the 60-minute access token ends, one refresh at a time, and keep
/// only the newest refresh token.
@lazySingleton
class SessionManager {
  SessionManager(
    this._storage,
    @Named(refreshDioName) this._refreshDio,
    this._events, {
    @ignoreParam DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  static const refreshPath = '/auth/refresh';
  static const refreshMargin = Duration(seconds: 60);

  final TokenStorage _storage;
  final Dio _refreshDio;
  final ApiEvents _events;
  final DateTime Function() _now;

  Future<String>? _ongoingRefresh;

  Future<bool> get isSignedIn async => await _storage.read() != null;

  /// Stores the tokens of a sign-in answer (email, Google, Apple, password
  /// change). Call it from the auth repository after a successful sign-in.
  Future<void> start(Map<String, dynamic> signInResponse) => _storage.save(
    AuthTokens.fromSignInResponse(signInResponse, receivedAt: _now()),
  );

  /// The access token to send, refreshed first if it ends within
  /// [refreshMargin]. Null when signed out.
  Future<String?> accessToken() async {
    final tokens = await _storage.read();
    if (tokens == null) return null;
    if (!tokens.expiresWithin(refreshMargin, now: _now())) {
      return tokens.accessToken;
    }
    return refresh();
  }

  /// Gets a new access token. Callers that arrive while a refresh is running
  /// share it: sending a second one could end the session on every phone.
  ///
  /// Throws [SessionEndedException] when the session is over, or a
  /// [DioException] when the server couldn't be reached (tokens are kept).
  Future<String> refresh() =>
      _ongoingRefresh ??= _refresh().whenComplete(() => _ongoingRefresh = null);

  Future<String> _refresh() async {
    final current = await _storage.read();
    if (current == null) {
      throw const SessionEndedException(ApiErrorCode.authRequired);
    }
    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        refreshPath,
        data: {'refresh_token': current.refreshToken},
      );
      final tokens = AuthTokens.fromSignInResponse(
        response.data ?? const {},
        receivedAt: _now(),
      );
      await _storage.save(tokens);
      return tokens.accessToken;
    } on DioException catch (e) {
      if (e.toFailure() case ApiFailure(:final code) when code.endsSession) {
        await end(code);
        throw SessionEndedException(code);
      }
      rethrow;
    }
  }

  /// The refresh token to hand to `auth/logout`, if signed in.
  Future<String?> get currentRefreshToken async =>
      (await _storage.read())?.refreshToken;

  /// Forgets the session after the user signs out. Unlike [end], it sends
  /// no [SessionEnded] event: the sign-out flow updates the app itself.
  Future<void> clear() => _storage.clear();

  /// Clears the tokens and tells the app to show sign-in.
  /// Does nothing when already signed out, so the event fires once.
  Future<void> end(ApiErrorCode reason) async {
    if (await _storage.read() == null) return;
    await _storage.clear();
    _events.add(SessionEnded(reason));
  }
}
