import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';

abstract interface class PricingRepository {
  /// Recent prices from memory, else from the server. [refresh] skips memory,
  /// e.g. right before a paid action.
  Future<Result<PriceList>> fetch({bool refresh = false});
}
