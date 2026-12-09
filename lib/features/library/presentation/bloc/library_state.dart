part of 'library_bloc.dart';

enum LibraryStatus { loading, ready, failure }

class LibraryState extends Equatable {
  const LibraryState({
    this.status = LibraryStatus.loading,
    this.filter,
    this.items = const [],
    this.nextCursor,
    this.loadingMore = false,
    this.failure,
  });

  final LibraryStatus status;

  /// Null: every kind.
  final WorkKind? filter;
  final List<LibraryItem> items;
  final String? nextCursor;
  final bool loadingMore;
  final Failure? failure;

  bool get hasMore => nextCursor != null;

  /// Works the server is making now: the list refreshes while there are any.
  bool get hasWorking => items.any((item) => item.state == WorkState.working);

  LibraryState copyWith({
    LibraryStatus? status,
    WorkKind? Function()? filter,
    List<LibraryItem>? items,
    String? Function()? nextCursor,
    bool? loadingMore,
    Failure? Function()? failure,
  }) => LibraryState(
    status: status ?? this.status,
    filter: filter == null ? this.filter : filter(),
    items: items ?? this.items,
    nextCursor: nextCursor == null ? this.nextCursor : nextCursor(),
    loadingMore: loadingMore ?? this.loadingMore,
    failure: failure == null ? this.failure : failure(),
  );

  @override
  List<Object?> get props => [
    status,
    filter,
    items,
    nextCursor,
    loadingMore,
    failure,
  ];
}
