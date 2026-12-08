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
      throw StateError(
        'API_BASE_URL is missing. Run the app with '
        '--dart-define-from-file=env/dev.json (or use `make run-dev`).',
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

  final AppEnvironment environment;

  /// `{BASE}` in the API reference: the server host, with no path.
  /// Media links the API returns (`/api/v1/...`) are resolved against it.
  final String baseUrl;

  final bool enableNetworkLogs;

  /// The app always calls `/api/v1/...`, never the website's `/api/...`.
  String get apiUrl => '$baseUrl/api/v1';

  bool get isProd => environment == AppEnvironment.prod;
}
