import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/usecase/usecase.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';
import 'package:rushd_studio/features/startup/domain/repositories/launch_config_repository.dart';

@injectable
class GetLaunchConfig implements UseCase<LaunchConfig, NoParams> {
  const GetLaunchConfig(this._repository);

  final LaunchConfigRepository _repository;

  @override
  Future<Result<LaunchConfig>> call([NoParams params = const NoParams()]) =>
      _repository.fetch();
}
