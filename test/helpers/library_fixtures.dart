import 'package:rushd_studio/features/library/domain/entities/library_item.dart';

/// `GET /library` as the API reference shows it.
const libraryAnswer = <String, dynamic>{
  'items': [
    {
      'kind': 'film',
      'id': 40,
      'title': 'الملف اللي طلع برّا',
      'status': 'done',
      'state': 'ready',
      'created_at': '2026-12-06T13:18:51Z',
      'thumb_url': '/api/v1/brand-films/40/cover?v=1796566280&mt=abc',
      'stage': '',
      'format': '9:16',
      'has_final': true,
      'scene_count': 6,
    },
    {
      'kind': 'post',
      'id': 311,
      'title': 'قهوة الصباح',
      'status': 'ok',
      'state': 'ready',
      'created_at': '2026-12-05T08:02:10',
      'thumb_url': null,
      'platform': 'instagram',
      'aspect': '4:5',
      'video_status': '',
      'publish_date': null,
    },
  ],
  'next_cursor': 'WyIyMDI2LTEyLTAzIl0',
};

LibraryItem work(
  int id, {
  WorkKind kind = WorkKind.deck,
  WorkState state = WorkState.ready,
  String title = 'عمل',
  int? count,
}) => LibraryItem(
  kind: kind,
  id: id,
  title: '$title $id',
  state: state,
  createdAt: DateTime.utc(2026, 12, 9, 9),
  count: count,
);
