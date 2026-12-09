import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/features/home/data/models/home_model.dart';

abstract interface class HomeRemoteDataSource {
  Future<HomeModel> fetch();
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<HomeModel> fetch() async {
    final response = await _dio.get<Map<String, dynamic>>('/home');
    return HomeModel.fromJson(response.data!);
  }
}
