import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/config/app_config.dart';
import 'package:rushd_studio/core/network/dio_factory.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Registers third-party types that can't carry injectable annotations.
@module
abstract class RegisterModule {
  @singleton
  AppConfig get appConfig => AppConfig.fromEnvironment();

  @preResolve
  @singleton
  Future<SharedPreferencesWithCache> get sharedPreferences =>
      SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      );

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Dio dio(AppConfig config, AuthInterceptor authInterceptor) =>
      createDio(config: config, interceptors: [authInterceptor]);
}
