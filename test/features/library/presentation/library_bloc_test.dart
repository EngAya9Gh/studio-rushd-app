import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/domain/repositories/library_repository.dart';
import 'package:rushd_studio/features/library/domain/usecases/get_library_page.dart';
import 'package:rushd_studio/features/library/presentation/bloc/library_bloc.dart';

import '../../../helpers/library_fixtures.dart';

/// Serves pages from [pages] by cursor, and records every request.
class _FakeRepository implements LibraryRepository {
  _FakeRepository(this.pages);

  Map<String?, LibraryResults> pages;
  final requests = <({Set<WorkKind> kinds, String? cursor})>[];

  @override
  Future<Result<LibraryResults>> fetchPage({
    Set<WorkKind> kinds = const {},
    String? cursor,
    int limit = 20,
  }) async {
    requests.add((kinds: kinds, cursor: cursor));
    return Ok(pages[cursor]!);
  }
}

void main() {
  late _FakeRepository repository;
  late LibraryBloc bloc;
  var closed = false;

  LibraryBloc build(Map<String?, LibraryResults> pages) {
    repository = _FakeRepository(pages);
    return bloc = LibraryBloc(GetLibraryPage(repository));
  }

  setUp(() => closed = false);
  tearDown(() async {
    if (!closed) await bloc.close();
  });

  /// Blocs made inside fakeAsync must close inside it too.
  void closeIn(FakeAsync async) {
    unawaited(bloc.close());
    async.flushMicrotasks();
    closed = true;
  }

  test('loads the first page', () async {
    build({
      null: LibraryResults(items: [work(1), work(2)], nextCursor: 'p2'),
    }).add(const LibraryStarted());

    final ready = await bloc.stream.firstWhere(
      (state) => state.status == LibraryStatus.ready,
    );
    expect(ready.items.map((item) => item.id), [1, 2]);
    expect(ready.hasMore, isTrue);
  });

  test('a filter asks the server for that kind only', () async {
    build({
      null: LibraryResults(items: [work(1, kind: WorkKind.film)]),
    }).add(const LibraryFilterChanged(WorkKind.film));

    await bloc.stream.firstWhere(
      (state) => state.status == LibraryStatus.ready,
    );
    expect(repository.requests.single.kinds, {WorkKind.film});
    expect(bloc.state.filter, WorkKind.film);
  });

  test('the next page is appended, without repeating works', () async {
    build({
      null: LibraryResults(items: [work(1), work(2)], nextCursor: 'p2'),
      'p2': LibraryResults(items: [work(2), work(3)]),
    }).add(const LibraryStarted());
    await bloc.stream.firstWhere((s) => s.status == LibraryStatus.ready);

    bloc.add(const LibraryNextPageRequested());
    final more = await bloc.stream.firstWhere(
      (state) => !state.loadingMore && state.items.length > 2,
    );

    expect(more.items.map((item) => item.id), [1, 2, 3]);
    expect(more.hasMore, isFalse);
  });

  test('while a work is being made, the list refreshes every 10 s', () {
    fakeAsync((async) {
      build({
        null: LibraryResults(items: [work(1, state: WorkState.working)]),
      }).add(const LibraryStarted());
      async.flushMicrotasks();
      expect(repository.requests, hasLength(1));

      // The work finishes on the server.
      repository.pages = {
        null: LibraryResults(items: [work(1), work(5)]),
      };
      async
        ..elapse(const Duration(seconds: 10))
        ..flushMicrotasks();

      expect(repository.requests, hasLength(2));
      expect(bloc.state.items.map((item) => item.id), [5, 1]);
      expect(bloc.state.hasWorking, isFalse);

      // Nothing is being made any more: polling stops.
      async.elapse(const Duration(seconds: 30));
      expect(repository.requests, hasLength(2));
      closeIn(async);
    });
  });

  test('stops polling when hidden, and reads once on return', () {
    fakeAsync((async) {
      build({
        null: LibraryResults(items: [work(1, state: WorkState.working)]),
      }).add(const LibraryStarted());
      async.flushMicrotasks();

      bloc.add(const LibraryVisibilityChanged(visible: false));
      async.elapse(const Duration(seconds: 30));
      expect(repository.requests, hasLength(1));

      bloc.add(const LibraryVisibilityChanged(visible: true));
      async.flushMicrotasks();
      expect(repository.requests, hasLength(2));
      closeIn(async);
    });
  });
}
