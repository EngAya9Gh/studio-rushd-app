import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/features/pricing/data/models/price_list_model.dart';

import '../../../helpers/price_fixtures.dart';

void main() {
  test('reads prices by the API field paths', () {
    expect(samplePrices.postImage, 2);
    expect(samplePrices.plan, 0);
    expect(samplePrices.deckPerSlide, 1);
    expect(samplePrices.productPhoto, 2);
    expect(samplePrices['brand_film.voice_per_1k'], 2.25);
    expect(samplePrices['product_studio.ad_clip'], 18);
  });

  test('prices an object with a total at its own path', () {
    expect(samplePrices['brand_film.tiers.cinematic'], 30);
    expect(samplePrices['brand_film.tiers.cinematic.clip'], 28);
  });

  test('ignores lists and text, and missing prices are null', () {
    final prices = PriceListModel.fromJson(const {
      'post': {'image': 'two'},
      'packs': [1, 2],
    });

    expect(prices.postImage, isNull);
    expect(prices.deckPerSlide, isNull);
  });
}
