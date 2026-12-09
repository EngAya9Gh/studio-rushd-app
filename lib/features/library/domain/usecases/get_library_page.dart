import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/domain/repositories/library_repository.dart';

@injectable
class GetLibraryPage {
  const GetLibraryPage(this._repository);

  final LibraryRepository _repository;

  Future<Result<LibraryResults>> call({
    Set<WorkKind> kinds = const {},
    String? cursor,
    int limit = 20,
  }) => _repository.fetchPage(kinds: kinds, cursor: cursor, limit: limit);
}
