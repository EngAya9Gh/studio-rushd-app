import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';

abstract interface class LaunchConfigRepository {
  Future<Result<LaunchConfig>> fetch();
}
