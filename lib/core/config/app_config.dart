import 'package:flutter/foundation.dart';

enum AppEnvironment { dev, staging, prod }

/// Build-time configuration, read from `--dart-define-from-file=env/<env>.json`.
@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.baseUrl,
    required this.enableNetworkLogs,
  });

  factory AppConfig.fromEnvironment() {
    const env = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
    const baseUrl = String.fromEnvironment('API_BASE_URL');
    const enableNetworkLogs = bool.fromEnvironment('ENABLE_NETWORK_LOGS');

    if (baseUrl.isEmpty) {
      // A release must say which server it talks to.
      if (kReleaseMode) {
        throw StateError(
          'API_BASE_URL is missing. Build with '
          '--dart-define-from-file=env/prod.json (or use `make build-apk`).',
        );
      }
      // A plain `flutter run` in development: use env/dev.json's values.
      debugPrint(
        'API_BASE_URL not set: using the dev server $_devBaseUrl. '
        'Pass --dart-define-from-file=env/<env>.json to choose another.',
      );
      return const AppConfig(
        environment: AppEnvironment.dev,
        baseUrl: _devBaseUrl,
        enableNetworkLogs: true,
      );
    }

    return AppConfig(
      environment: AppEnvironment.values.byName(env),
      baseUrl: baseUrl.endsWith('/')
          ? baseUrl.substring(0, baseUrl.length - 1)
          : baseUrl,
      // Never log requests in release builds, whatever the env says.
      enableNetworkLogs: enableNetworkLogs && !kReleaseMode,
    );
  }

  /// Keep equal to API_BASE_URL in env/dev.json.
  static const _devBaseUrl = 'https://studio.rushdai.com';

  final AppEnvironment environment;

  /// `{BASE}` in the API reference: the server host, with no path.
  /// Media links the API returns (`/api/v1/...`) are resolved against it.
  final String baseUrl;

  final bool enableNetworkLogs;

  /// The app always calls `/api/v1/...`, never the website's `/api/...`.
  String get apiUrl => '$baseUrl/api/v1';

  bool get isProd => environment == AppEnvironment.prod;
}
