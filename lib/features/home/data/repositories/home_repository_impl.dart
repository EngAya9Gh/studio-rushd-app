import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/home/data/datasources/home_remote_data_source.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';
import 'package:rushd_studio/features/home/domain/repositories/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remote);

  final HomeRemoteDataSource _remote;

  @override
  Future<Result<HomeOverview>> fetchOverview() =>
      guard(() async => (await _remote.fetch()).toEntity());
}
