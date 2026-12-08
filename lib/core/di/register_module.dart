import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rushd_studio/core/config/app_config.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/network/dio_factory.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';
import 'package:rushd_studio/core/network/interceptors/request_in_progress_interceptor.dart';
import 'package:rushd_studio/core/network/interceptors/upgrade_required_interceptor.dart';
import 'package:rushd_studio/core/session/session_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Registers third-party types that can't carry injectable annotations.
@module
abstract class RegisterModule {
  @singleton
  AppConfig get appConfig => AppConfig.fromEnvironment();

  @preResolve
  @singleton
  Future<ClientInfo> get clientInfo async => ClientInfo.current(
    appVersion: (await PackageInfo.fromPlatform()).version,
  );

  @preResolve
  @singleton
  Future<SharedPreferencesWithCache> get sharedPreferences =>
      SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      );

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  /// The Dio every remote data source uses.
  @lazySingleton
  Dio dio(
    AppConfig config,
    ClientInfo client,
    SessionManager session,
    ApiEvents events,
  ) => createDio(
    config: config,
    client: client,
    interceptors: (dio) => [
      AuthInterceptor(session, retry: dio.fetch),
      RequestInProgressInterceptor(retry: dio.fetch),
      UpgradeRequiredInterceptor(events),
    ],
  );

  @Named(refreshDioName)
  @lazySingleton
  Dio refreshDio(AppConfig config, ClientInfo client) =>
      createDio(config: config, client: client);
}
