import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:rushd_studio/core/config/app_config.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/network/api_headers.dart';

/// DI name of the bare Dio used only for `auth/refresh`: it has no auth
/// interceptor, so a refresh can never wait on itself.
const refreshDioName = 'refreshDio';

/// Builds a [Dio] for `{BASE}/api/v1` with the headers the API expects on
/// every call. [interceptors] receives the Dio so they can retry through it.
Dio createDio({
  required AppConfig config,
  required ClientInfo client,
  List<Interceptor> Function(Dio dio)? interceptors,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiUrl,
      connectTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
      headers: {
        Headers.acceptHeader: Headers.jsonContentType,
        ApiHeaders.client: client.platform,
        ApiHeaders.appVersion: client.appVersion,
      },
    ),
  );

  if (interceptors != null) dio.interceptors.addAll(interceptors(dio));
  // Last, so it logs what is really sent. Headers stay out: they hold tokens.
  if (config.enableNetworkLogs) {
    dio.interceptors.add(PrettyDioLogger(requestBody: true));
  }
  return dio;
}
