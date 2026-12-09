part of 'library_bloc.dart';

sealed class LibraryEvent extends Equatable {
  const LibraryEvent();

  @override
  List<Object?> get props => const [];
}

/// Events that load the first page. A newer one cancels an older one, so a
/// quick change of filter never shows the previous filter's works.
sealed class LibraryLoadEvent extends LibraryEvent {
  const LibraryLoadEvent();
}

final class LibraryStarted extends LibraryLoadEvent {
  const LibraryStarted();
}

/// [kind] null: every kind.
final class LibraryFilterChanged extends LibraryLoadEvent {
  const LibraryFilterChanged(this.kind);

  final WorkKind? kind;

  @override
  List<Object?> get props => [kind];
}

/// Pull to refresh: the works stay on screen meanwhile.
final class LibraryRefreshed extends LibraryLoadEvent {
  const LibraryRefreshed();
}

/// The user scrolled near the end.
final class LibraryNextPageRequested extends LibraryEvent {
  const LibraryNextPageRequested();
}

/// The screen came into view or left it (tab change, app in background).
final class LibraryVisibilityChanged extends LibraryEvent {
  const LibraryVisibilityChanged({required this.visible});

  final bool visible;

  @override
  List<Object?> get props => [visible];
}

final class _LibraryPolled extends LibraryEvent {
  const _LibraryPolled();
}
