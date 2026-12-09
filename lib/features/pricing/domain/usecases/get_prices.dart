import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';
import 'package:rushd_studio/features/pricing/domain/repositories/pricing_repository.dart';

@injectable
class GetPrices {
  const GetPrices(this._repository);

  final PricingRepository _repository;

  Future<Result<PriceList>> call({bool refresh = false}) =>
      _repository.fetch(refresh: refresh);
}
