import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/session/session_manager.dart';
import 'package:rushd_studio/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:rushd_studio/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/domain/entities/sign_in_result.dart';
import 'package:rushd_studio/features/auth/domain/entities/user.dart';

import '../../../helpers/fake_token_storage.dart';

class _FakeRemote implements AuthRemoteDataSource {
  _FakeRemote({this.signInAnswer, this.error});

  final Map<String, dynamic>? signInAnswer;
  final DioException? error;
  String? loggedOutWith;

  @override
  Future<Map<String, dynamic>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (error case final error?) throw error;
    return signInAnswer!;
  }

  @override
  Future<void> register(Registration registration) async {}

  @override
  Future<void> forgotPassword(String email) async {}

  @override
  Future<void> logout({String? refreshToken}) async {
    loggedOutWith = refreshToken;
    if (error case final error?) throw error;
  }
}

void main() {
  late FakeTokenStorage storage;
  late SessionManager session;

  const answer = {
    'token': 'access',
    'token_type': 'Bearer',
    'expires_in': 3600,
    'refresh_token': 'refresh',
    'session_id': 412,
    'deletion_cancelled': true,
    'user': {
      'id': 87,
      'email': 'sara@example.com',
      'name': 'Sara',
      'is_admin': false,
      'credits': 120,
      'default_theme_key': 'qahwa-house',
    },
  };

  setUp(() {
    storage = FakeTokenStorage();
    session = SessionManager(storage, Dio(), ApiEvents());
  });

  test('signing in stores the session and reads the user', () async {
    final repository = AuthRepositoryImpl(
      _FakeRemote(signInAnswer: answer),
      session,
    );

    final result = await repository.signInWithEmail(
      email: 'sara@example.com',
      password: 'secret123',
    );

    final signIn = (result as Ok<SignInResult>).data;
    expect(
      signIn.user,
      const User(
        id: 87,
        email: 'sara@example.com',
        name: 'Sara',
        credits: 120,
        defaultThemeKey: 'qahwa-house',
      ),
    );
    expect(signIn.deletionCancelled, isTrue);
    expect(storage.tokens?.refreshToken, 'refresh');
  });

  test(
    'a refused sign-in returns the API failure and stores nothing',
    () async {
      final request = RequestOptions(path: '/auth/login');
      final repository = AuthRepositoryImpl(
        _FakeRemote(
          error: DioException(
            requestOptions: request,
            type: DioExceptionType.badResponse,
            response: Response<dynamic>(
              requestOptions: request,
              statusCode: 401,
              data: {
                'error': {'code': 'invalid_credentials', 'status': 401},
              },
            ),
          ),
        ),
        session,
      );

      final result = await repository.signInWithEmail(
        email: 'sara@example.com',
        password: 'wrong',
      );

      expect(
        result,
        isA<Err<Object?>>().having(
          (e) => (e.failure as ApiFailure).code,
          'code',
          ApiErrorCode.invalidCredentials,
        ),
      );
      expect(storage.tokens, isNull);
    },
  );

  test(
    'signing out clears the phone even when the server is unreachable',
    () async {
      final remote = _FakeRemote(
        signInAnswer: answer,
        error: DioException.connectionError(
          requestOptions: RequestOptions(path: '/auth/logout'),
          reason: 'offline',
        ),
      );
      await session.start(answer);

      await AuthRepositoryImpl(remote, session).signOut();

      expect(remote.loggedOutWith, 'refresh');
      expect(storage.tokens, isNull);
    },
  );
}
