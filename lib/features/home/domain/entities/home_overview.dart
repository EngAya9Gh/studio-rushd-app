import 'package:equatable/equatable.dart';
import 'package:rushd_studio/features/auth/domain/entities/user.dart';

/// What the home screen shows, from one call.
class HomeOverview extends Equatable {
  const HomeOverview({
    required this.user,
    required this.credits,
    this.brand,
    this.todayPost,
  });

  final User user;
  final num credits;

  /// The default brand, else the newest. Null: offer to create one.
  final BrandSummary? brand;

  /// Today's post from the marketing plan, if there is one.
  final TodayPost? todayPost;

  /// The name in the header: the brand's, else the user's.
  String get displayName => brand?.name ?? user.name;

  @override
  List<Object?> get props => [user, credits, brand, todayPost];
}

class BrandSummary extends Equatable {
  const BrandSummary({
    required this.id,
    required this.key,
    required this.name,
    this.logoUrl,
  });

  final int id;
  final String key;
  final String name;

  /// Signed path under `{BASE}`; opens without a token.
  final String? logoUrl;

  @override
  List<Object?> get props => [id, key, name, logoUrl];
}

class TodayPost extends Equatable {
  const TodayPost({
    required this.planId,
    required this.itemId,
    required this.topic,
    required this.platform,
    required this.status,
    this.postId,
  });

  final int planId;
  final int itemId;
  final String topic;
  final String platform;
  final String status;

  /// Set once the post's picture and text are made.
  final int? postId;

  bool get isReady => postId != null;

  @override
  List<Object?> get props => [planId, itemId, topic, platform, status, postId];
}
