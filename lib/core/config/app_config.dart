import 'package:flutter/foundation.dart';

enum AppEnvironment { dev, staging, prod }

/// Build-time configuration, read from `--dart-define-from-file=env/<env>.json`.
@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.enableNetworkLogs,
  });

  factory AppConfig.fromEnvironment() {
    const env = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
    const apiBaseUrl = String.fromEnvironment('API_BASE_URL');
    const enableNetworkLogs = bool.fromEnvironment('ENABLE_NETWORK_LOGS');

    if (apiBaseUrl.isEmpty) {
      throw StateError(
        'API_BASE_URL is missing. Run the app with '
        '--dart-define-from-file=env/dev.json (or use `make run-dev`).',
      );
    }

    return AppConfig(
      environment: AppEnvironment.values.byName(env),
      apiBaseUrl: apiBaseUrl,
      // Never log request bodies in release builds, whatever the env says.
      enableNetworkLogs: enableNetworkLogs && !kReleaseMode,
    );
  }

  final AppEnvironment environment;
  final String apiBaseUrl;
  final bool enableNetworkLogs;

  bool get isProd => environment == AppEnvironment.prod;
}
