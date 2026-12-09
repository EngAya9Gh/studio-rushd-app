import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/create/presentation/widgets/create_tools.dart';
import 'package:rushd_studio/features/pricing/data/models/price_list_model.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

import '../../../helpers/price_fixtures.dart';

void main() {
  final ar = lookupAppLocalizations(const Locale('ar'));

  test('words prices as the design does', () {
    expect(ToolKind.post.priceLabel(samplePrices, ar), 'رصيدان');
    expect(ToolKind.plan.priceLabel(samplePrices, ar), 'الخطة مجانية');
    expect(ToolKind.deck.priceLabel(samplePrices, ar), 'رصيد للشريحة');
    expect(ToolKind.shoot.priceLabel(samplePrices, ar), 'رصيدان للصورة');
    expect(ToolKind.film.priceLabel(samplePrices, ar), 'السعر لكل خطوة');
    expect(ToolKind.brand.priceLabel(samplePrices, ar), 'ابدأ هنا');
    expect(ToolKind.catalog.priceLabel(samplePrices, ar), 'من رصيد واحد');
    expect(ToolKind.video.priceLabel(samplePrices, ar), 'من 5 أرصدة');
  });

  test('uses the genitive dual after «من»', () {
    final prices = PriceListModel.fromJson(const {
      'catalog': {'catalog': 2},
    });
    expect(ToolKind.catalog.priceLabel(prices, ar), 'من رصيدين');
  });

  test('follows Arabic number agreement', () {
    String post(num credits) => ToolKind.post.priceLabel(
      PriceListModel.fromJson({
        'post': {'image': credits},
      }),
      ar,
    )!;

    expect(post(1), 'رصيد واحد');
    expect(post(3), '3 أرصدة');
    expect(post(11), '11 رصيداً');
    expect(post(2.5), '2.5 رصيد');
  });

  test('shows no number it does not have', () {
    expect(ToolKind.post.priceLabel(null, ar), isNull);
    expect(
      ToolKind.video.priceLabel(PriceListModel.fromJson(const {}), ar),
      isNull,
    );
  });

  test('every tool appears in exactly one group', () {
    final listed = [for (final group in CreateGroup.values) ...group.tools];
    expect(listed.toSet(), ToolKind.values.toSet());
    expect(listed, hasLength(ToolKind.values.length));
  });
}
