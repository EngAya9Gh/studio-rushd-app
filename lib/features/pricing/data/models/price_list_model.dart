import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';

/// Reads `GET /prices`. Each group is one tool, and a price's key is its
/// path, as the API guide names them: `deck.per_slide`,
/// `brand_film.tiers.cinematic.per_scene`, `director.free_left`.
/// Every number is kept at any depth; text (`unit`) and lists (`packs`,
/// read by the store screen) are skipped, so new fields never break the app.
abstract final class PriceListModel {
  static PriceList fromJson(Map<String, dynamic> json) {
    final credits = <String, num>{};

    void walk(String path, Object? value) {
      switch (value) {
        case final num number:
          credits[path] = number;
        case final Map<String, dynamic> map:
          for (final MapEntry(:key, :value) in map.entries) {
            walk(path.isEmpty ? key : '$path.$key', value);
          }
      }
    }

    walk('', json);
    return PriceList(credits);
  }
}
