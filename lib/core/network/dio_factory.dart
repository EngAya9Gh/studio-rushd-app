import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:rushd_studio/core/config/app_config.dart';

/// Builds the single [Dio] instance shared by every remote data source.
Dio createDio({
  required AppConfig config,
  List<Interceptor> interceptors = const [],
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
      headers: const {
        Headers.acceptHeader: Headers.jsonContentType,
        'Accept-Language': 'ar',
      },
    ),
  );

  dio.interceptors.addAll(interceptors);
  if (config.enableNetworkLogs) {
    dio.interceptors.add(
      PrettyDioLogger(requestHeader: true, requestBody: true),
    );
  }
  return dio;
}
