import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/domain/usecases/get_library_page.dart';

part 'library_event.dart';
part 'library_state.dart';

/// أعمالي: the user's works, page by page, with a kind filter.
///
/// Follows the API's polling rules: while a visible work is being made,
/// re-read the first page every 10 seconds; stop when the screen is hidden
/// or the app goes to the background, and read once on return.
@injectable
class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  LibraryBloc(this._getPage) : super(const LibraryState()) {
    on<LibraryLoadEvent>(_onLoad, transformer: restartable());
    on<LibraryNextPageRequested>(_onNextPage, transformer: droppable());
    on<_LibraryPolled>(_onPolled, transformer: droppable());
    on<LibraryVisibilityChanged>(_onVisibilityChanged);
  }

  static const pollEvery = Duration(seconds: 10);

  final GetLibraryPage _getPage;
  Timer? _poller;
  bool _visible = true;

  Set<WorkKind> _kinds(WorkKind? filter) => {?filter};

  Future<void> _onLoad(
    LibraryLoadEvent event,
    Emitter<LibraryState> emit,
  ) async {
    final filter = switch (event) {
      LibraryFilterChanged(:final kind) => kind,
      _ => state.filter,
    };
    // A new filter starts empty; a refresh keeps the works on screen.
    if (event is! LibraryRefreshed) {
      emit(LibraryState(filter: filter));
    }

    final result = await _getPage(kinds: _kinds(filter));
    emit(
      result.fold(
        onErr: (failure) => state.copyWith(
          status: LibraryStatus.failure,
          failure: () => failure,
        ),
        onOk: (page) => LibraryState(
          status: LibraryStatus.ready,
          filter: filter,
          items: page.items,
          nextCursor: page.nextCursor,
        ),
      ),
    );
  }

  Future<void> _onNextPage(
    LibraryNextPageRequested event,
    Emitter<LibraryState> emit,
  ) async {
    if (!state.hasMore || state.status != LibraryStatus.ready) return;
    final filter = state.filter;
    emit(state.copyWith(loadingMore: true));

    final result = await _getPage(
      kinds: _kinds(filter),
      cursor: state.nextCursor,
    );
    if (state.filter != filter) return;
    emit(
      result.fold(
        onErr: (_) => state.copyWith(loadingMore: false),
        onOk: (page) {
          final known = {for (final item in state.items) item.key};
          return state.copyWith(
            loadingMore: false,
            items: [
              ...state.items,
              ...page.items.where((item) => !known.contains(item.key)),
            ],
            nextCursor: () => page.nextCursor,
          );
        },
      ),
    );
  }

  /// Updates the works that changed, and puts new ones on top. The pages
  /// already loaded and the cursor stay as they are.
  Future<void> _onPolled(
    _LibraryPolled event,
    Emitter<LibraryState> emit,
  ) async {
    final filter = state.filter;
    final result = await _getPage(kinds: _kinds(filter));
    if (state.filter != filter) return;
    if (result case Ok(data: LibraryResults(items: final fresh))) {
      final byKey = {for (final item in fresh) item.key: item};
      final known = {for (final item in state.items) item.key};
      emit(
        state.copyWith(
          items: [
            ...fresh.where((item) => !known.contains(item.key)),
            for (final item in state.items) byKey[item.key] ?? item,
          ],
        ),
      );
    }
  }

  void _onVisibilityChanged(
    LibraryVisibilityChanged event,
    Emitter<LibraryState> emit,
  ) {
    final cameBack = event.visible && !_visible;
    _visible = event.visible;
    if (cameBack && state.status == LibraryStatus.ready) {
      add(const _LibraryPolled());
    }
    _syncPolling(state);
  }

  @override
  void onChange(Change<LibraryState> change) {
    super.onChange(change);
    // Runs before the new state is applied: decide from the next state.
    _syncPolling(change.nextState);
  }

  void _syncPolling(LibraryState state) {
    final shouldPoll = _visible && state.hasWorking;
    if (shouldPoll && _poller == null) {
      _poller = Timer.periodic(pollEvery, (_) => add(const _LibraryPolled()));
    } else if (!shouldPoll) {
      _poller?.cancel();
      _poller = null;
    }
  }

  @override
  Future<void> close() {
    _poller?.cancel();
    return super.close();
  }
}
