import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rushd_studio/core/utils/json_converters.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';

part 'library_item_model.freezed.dart';
part 'library_item_model.g.dart';

/// One item of `GET /library` (and of `in_progress` in `GET /home`).
/// Every item has the common fields; each kind adds a few of its own.
@freezed
abstract class LibraryItemModel with _$LibraryItemModel {
  const factory LibraryItemModel({
    required String kind,
    required int id,
    @ApiDateTimeConverter() required DateTime createdAt,
    @Default('') String title,
    @Default('ready') String state,
    String? thumbUrl,
    // film
    int? sceneCount,
    // deck
    int? slides,
    // plan
    int? posts,
    // shoot
    int? photos,
    // video, in seconds
    num? duration,
  }) = _LibraryItemModel;

  const LibraryItemModel._();

  factory LibraryItemModel.fromJson(Map<String, dynamic> json) =>
      _$LibraryItemModelFromJson(json);

  /// [baseUrl] resolves the signed path the API returns (`/api/v1/...`).
  LibraryItem toEntity({required String baseUrl}) => LibraryItem(
    kind: WorkKind.fromApi(kind),
    id: id,
    title: title,
    state: WorkState.fromApi(state),
    createdAt: createdAt,
    thumbnail: switch (thumbUrl) {
      final String path when path.isNotEmpty => Uri.parse('$baseUrl$path'),
      _ => null,
    },
    count: sceneCount ?? slides ?? posts ?? photos,
    duration: duration == null
        ? null
        : Duration(milliseconds: (duration! * 1000).round()),
  );
}

@freezed
abstract class LibraryResultsModel with _$LibraryResultsModel {
  const factory LibraryResultsModel({
    @Default([]) List<LibraryItemModel> items,
    String? nextCursor,
  }) = _LibraryPageModel;

  const LibraryResultsModel._();

  factory LibraryResultsModel.fromJson(Map<String, dynamic> json) =>
      _$LibraryResultsModelFromJson(json);

  LibraryResults toEntity({required String baseUrl}) => LibraryResults(
    items: [for (final item in items) item.toEntity(baseUrl: baseUrl)],
    nextCursor: nextCursor,
  );
}
