import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/config/app_config.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/data/datasources/library_remote_data_source.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/domain/repositories/library_repository.dart';

@LazySingleton(as: LibraryRepository)
class LibraryRepositoryImpl implements LibraryRepository {
  const LibraryRepositoryImpl(this._remote, this._config);

  final LibraryRemoteDataSource _remote;
  final AppConfig _config;

  @override
  Future<Result<LibraryResults>> fetchPage({
    Set<WorkKind> kinds = const {},
    String? cursor,
    int limit = 20,
  }) => guard(() async {
    final page = await _remote.fetchPage(
      kinds: [for (final kind in kinds) kind.name],
      cursor: cursor,
      limit: limit,
    );
    return page.toEntity(baseUrl: _config.baseUrl);
  });
}
