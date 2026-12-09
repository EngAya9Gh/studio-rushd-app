import 'package:equatable/equatable.dart';

/// Every price the server charges now (`GET /prices`), in credits. Read
/// prices from here and show them before the user pays: they change on the
/// server, so the app never hard-codes them.
///
/// Prices are keyed by the API's dotted field names, e.g. `deck.per_slide`.
class PriceList extends Equatable {
  const PriceList(this._credits);

  final Map<String, num> _credits;

  /// Null when the server sends no such price.
  num? operator [](String key) => _credits[key];

  /// Social post: each picture.
  num? get postImage => this['post.image'];

  /// Marketing plan: the plan itself (0 = free).
  num? get plan => this['plan.plan'];

  /// Presentation: each slide designed.
  num? get deckPerSlide => this['deck.per_slide'];

  /// Product Studio: each ad photo.
  num? get productPhoto => this['product_studio.photo'];

  /// Catalog: designing one (AI backgrounds cost more).
  num? get catalog => this['catalog.catalog'];

  /// Video Studio: the cheapest job, editing (short clips cost more).
  num? get videoEdit => this['video_studio.edit'];

  @override
  List<Object?> get props => [_credits];
}
