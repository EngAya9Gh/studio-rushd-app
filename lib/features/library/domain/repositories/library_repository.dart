import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';

abstract interface class LibraryRepository {
  /// One page of the user's works, newest first. An empty [kinds] means all.
  Future<Result<LibraryResults>> fetchPage({
    Set<WorkKind> kinds = const {},
    String? cursor,
    int limit = 20,
  });
}
