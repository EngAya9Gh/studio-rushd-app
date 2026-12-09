import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/features/library/data/models/library_item_model.dart';

abstract interface class LibraryRemoteDataSource {
  Future<LibraryResultsModel> fetchPage({
    required List<String> kinds,
    required int limit,
    String? cursor,
  });
}

@LazySingleton(as: LibraryRemoteDataSource)
class LibraryRemoteDataSourceImpl implements LibraryRemoteDataSource {
  const LibraryRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<LibraryResultsModel> fetchPage({
    required List<String> kinds,
    required int limit,
    String? cursor,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/library',
      queryParameters: {
        if (kinds.isNotEmpty) 'kind': kinds.join(','),
        'limit': limit,
        'cursor': ?cursor,
      },
    );
    return LibraryResultsModel.fromJson(response.data!);
  }
}
