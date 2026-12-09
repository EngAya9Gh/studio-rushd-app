import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';

abstract interface class HomeRepository {
  Future<Result<HomeOverview>> fetchOverview();
}
