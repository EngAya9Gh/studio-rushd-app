import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';

/// Reads `GET /prices` without assuming more of its shape than the API guide
/// gives (field paths such as `deck.per_slide`), so new or reshaped fields
/// never break the app:
/// - every number becomes `section.field` → value, at any depth;
/// - an object that holds a `total` (e.g. a film tier: picture + clip) is
///   also priced at its own path, e.g. `brand_film.tiers.cinematic` → 30.
abstract final class PriceListModel {
  static PriceList fromJson(Map<String, dynamic> json) {
    final credits = <String, num>{};

    void walk(String path, Object? value) {
      switch (value) {
        case final num number:
          credits[path] = number;
        case final Map<String, dynamic> map:
          if (map['total'] case final num total) credits[path] = total;
          for (final MapEntry(:key, :value) in map.entries) {
            walk(path.isEmpty ? key : '$path.$key', value);
          }
      }
    }

    walk('', json);
    return PriceList(credits);
  }
}
