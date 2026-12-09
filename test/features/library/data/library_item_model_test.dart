import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/features/library/data/models/library_item_model.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';

import '../../../helpers/library_fixtures.dart';

void main() {
  final page = LibraryResultsModel.fromJson(
    libraryAnswer,
  ).toEntity(baseUrl: 'https://studio.rushdai.com');

  test('reads the library answer', () {
    final film = page.items.first;

    expect(film.kind, WorkKind.film);
    expect(film.state, WorkState.ready);
    expect(film.count, 6);
    expect(
      film.thumbnail.toString(),
      'https://studio.rushdai.com/api/v1/brand-films/40/cover?v=1796566280&mt=abc',
    );
    expect(page.nextCursor, 'WyIyMDI2LTEyLTAzIl0');
  });

  test('reads zone-less times as UTC and a missing picture as null', () {
    final post = page.items.last;

    expect(post.createdAt, DateTime.utc(2026, 12, 5, 8, 2, 10));
    expect(post.thumbnail, isNull);
  });

  test('keeps kinds and states it does not know', () {
    final item = LibraryItemModel.fromJson(const {
      'kind': 'podcast',
      'id': 1,
      'state': 'archived',
      'created_at': '2026-12-01T00:00:00Z',
    }).toEntity(baseUrl: '');

    expect(item.kind, WorkKind.unknown);
    expect(item.state, WorkState.ready);
  });
}
