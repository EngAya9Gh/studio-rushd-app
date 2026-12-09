import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/startup/data/datasources/launch_config_remote_data_source.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';
import 'package:rushd_studio/features/startup/domain/repositories/launch_config_repository.dart';

@LazySingleton(as: LaunchConfigRepository)
class LaunchConfigRepositoryImpl implements LaunchConfigRepository {
  const LaunchConfigRepositoryImpl(this._remote);

  final LaunchConfigRemoteDataSource _remote;

  @override
  Future<Result<LaunchConfig>> fetch() =>
      guard(() async => (await _remote.fetch()).toEntity());
}
