import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/usecase/usecase.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';
import 'package:rushd_studio/features/home/domain/repositories/home_repository.dart';

@injectable
class GetHomeOverview implements UseCase<HomeOverview, NoParams> {
  const GetHomeOverview(this._repository);

  final HomeRepository _repository;

  @override
  Future<Result<HomeOverview>> call([NoParams params = const NoParams()]) =>
      _repository.fetchOverview();
}
