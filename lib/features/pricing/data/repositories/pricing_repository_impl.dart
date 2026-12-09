import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/pricing/data/datasources/pricing_remote_data_source.dart';
import 'package:rushd_studio/features/pricing/data/models/price_list_model.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';
import 'package:rushd_studio/features/pricing/domain/repositories/pricing_repository.dart';

/// Keeps the last prices for a few minutes: the Create screen and each tool
/// show them, and they rarely change.
@LazySingleton(as: PricingRepository)
class PricingRepositoryImpl implements PricingRepository {
  PricingRepositoryImpl(this._remote, {@ignoreParam DateTime Function()? now})
    : _now = now ?? DateTime.now;

  static const maxAge = Duration(minutes: 5);

  final PricingRemoteDataSource _remote;
  final DateTime Function() _now;

  PriceList? _prices;
  DateTime _fetchedAt = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  Future<Result<PriceList>> fetch({bool refresh = false}) async {
    final prices = _prices;
    if (!refresh && prices != null && _now().difference(_fetchedAt) < maxAge) {
      return Ok(prices);
    }
    final result = await guard(
      () async => PriceListModel.fromJson(await _remote.fetch()),
    );
    if (result case Ok(:final data)) {
      _prices = data;
      _fetchedAt = _now();
    }
    return result;
  }
}
