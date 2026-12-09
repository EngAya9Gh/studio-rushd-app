import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/network/interceptors/auth_interceptor.dart';
import 'package:rushd_studio/features/startup/data/models/launch_config_model.dart';

abstract interface class LaunchConfigRemoteDataSource {
  Future<LaunchConfigModel> fetch();
}

@LazySingleton(as: LaunchConfigRemoteDataSource)
class LaunchConfigRemoteDataSourceImpl implements LaunchConfigRemoteDataSource {
  const LaunchConfigRemoteDataSourceImpl(this._dio);

  /// Public, and exempt from the version check, so it always answers.
  static const path = '/app/config';

  final Dio _dio;

  @override
  Future<LaunchConfigModel> fetch() async {
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      options: Options(extra: AuthInterceptor.public),
    );
    return LaunchConfigModel.fromJson(response.data!);
  }
}
