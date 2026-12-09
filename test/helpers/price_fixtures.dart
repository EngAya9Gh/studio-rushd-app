import 'package:rushd_studio/features/pricing/data/models/price_list_model.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';

/// A `GET /prices` answer built from the field paths in the API guide.
/// The exact nesting is unknown, so tests also cover other shapes.
const pricesAnswer = <String, dynamic>{
  'brand_film': {
    'script_credits': 3,
    'free_scripts_left': 1,
    'voice_per_1k': 2.25,
    'tiers': {
      'cinematic': {'picture': 2, 'clip': 28, 'total': 30},
      'simple': {'picture': 2, 'clip': 8, 'total': 10},
    },
  },
  'deck': {'per_slide': 1, 'video': 5},
  'post': {'image': 2, 'video': 10},
  'plan': {'plan': 0, 'post': 1, 'reel': 10},
  'product_studio': {'photo': 2, 'ad_clip': 18},
  'director': {'price': 1, 'free_left': 10, 'left': 40},
  'packs': [
    {'pack': 'starter', 'credits': 100},
  ],
};

final PriceList samplePrices = PriceListModel.fromJson(pricesAnswer);
