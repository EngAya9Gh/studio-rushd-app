import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rushd_studio/features/auth/data/models/user_model.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';

part 'home_model.freezed.dart';
part 'home_model.g.dart';

/// `GET /home`. `in_progress` is read by the library screen, not here.
@freezed
abstract class HomeModel with _$HomeModel {
  const factory HomeModel({
    required UserModel user,
    required num credits,
    BrandSummaryModel? brand,
    TodayPostModel? todayPost,
  }) = _HomeModel;

  const HomeModel._();

  factory HomeModel.fromJson(Map<String, dynamic> json) =>
      _$HomeModelFromJson(json);

  HomeOverview toEntity() => HomeOverview(
    user: user.toEntity(),
    credits: credits,
    brand: brand?.toEntity(),
    todayPost: todayPost?.toEntity(),
  );
}

@freezed
abstract class BrandSummaryModel with _$BrandSummaryModel {
  const factory BrandSummaryModel({
    required int id,
    required String key,
    required String name,
    String? logoUrl,
  }) = _BrandSummaryModel;

  const BrandSummaryModel._();

  factory BrandSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$BrandSummaryModelFromJson(json);

  BrandSummary toEntity() =>
      BrandSummary(id: id, key: key, name: name, logoUrl: logoUrl);
}

@freezed
abstract class TodayPostModel with _$TodayPostModel {
  const factory TodayPostModel({
    required int planId,
    required int itemId,
    @Default('') String topic,
    @Default('') String platform,
    @Default('') String status,
    int? postId,
  }) = _TodayPostModel;

  const TodayPostModel._();

  factory TodayPostModel.fromJson(Map<String, dynamic> json) =>
      _$TodayPostModelFromJson(json);

  TodayPost toEntity() => TodayPost(
    planId: planId,
    itemId: itemId,
    topic: topic,
    platform: platform,
    status: status,
    postId: postId,
  );
}
