import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/network/api_headers.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';

abstract interface class AuthRemoteDataSource {
  /// The raw sign-in answer: tokens for the session, and `user`.
  Future<Map<String, dynamic>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<void> register(Registration registration);

  Future<void> forgotPassword(String email);

  Future<void> logout({String? refreshToken});
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._dio, this._client);

  final Dio _dio;
  final ClientInfo _client;

  /// Sign-in calls are public and name the phone for support.
  Options get _signInOptions => Options(
    extra: AuthInterceptor.public,
    headers: {
      if (_client.deviceName.isNotEmpty)
        ApiHeaders.deviceName: _client.deviceName,
    },
  );

  @override
  Future<Map<String, dynamic>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'email': email, 'password': password},
      options: _signInOptions,
    );
    return response.data!;
  }

  @override
  Future<void> register(Registration registration) => _dio.post<void>(
    '/auth/register',
    data: {
      'email': registration.email,
      'password': registration.password,
      if (registration.name.isNotEmpty) 'name': registration.name,
      if (registration.phone.isNotEmpty) 'phone': registration.phone,
      if (registration.company.isNotEmpty) 'company': registration.company,
    },
    options: Options(extra: AuthInterceptor.public),
  );

  @override
  Future<void> forgotPassword(String email) => _dio.post<void>(
    '/auth/forgot',
    data: {'email': email},
    options: Options(extra: AuthInterceptor.public),
  );

  @override
  Future<void> logout({String? refreshToken}) => _dio.post<void>(
    '/auth/logout',
    data: {'refresh_token': ?refreshToken},
  );
}
