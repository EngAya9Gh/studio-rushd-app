import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract interface class PricingRemoteDataSource {
  Future<Map<String, dynamic>> fetch();
}

@LazySingleton(as: PricingRemoteDataSource)
class PricingRemoteDataSourceImpl implements PricingRemoteDataSource {
  const PricingRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Map<String, dynamic>> fetch() async {
    final response = await _dio.get<Map<String, dynamic>>('/prices');
    return response.data!;
  }
}
