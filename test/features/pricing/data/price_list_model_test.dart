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

  test('reads nested groups by their full path', () {
    expect(samplePrices['brand_film.tiers.cinematic.per_scene'], 30);
    expect(samplePrices['brand_film.tiers.simple.clip'], 6);
    expect(samplePrices['director.free_left'], 10);
    expect(samplePrices.catalog, 1);
    expect(samplePrices.videoEdit, 5);
  });

  test('skips text and lists', () {
    expect(samplePrices['unit'], isNull);
    expect(samplePrices['packs'], isNull);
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
