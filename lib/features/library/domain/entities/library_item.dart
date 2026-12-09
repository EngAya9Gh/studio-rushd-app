import 'package:equatable/equatable.dart';

/// The kinds of work the library lists, by their API name.
enum WorkKind {
  film,
  deck,
  post,
  shoot,
  plan,
  catalog,
  video,

  /// A kind newer than this app: shown, but opens nothing.
  unknown
  ;

  static WorkKind fromApi(String value) => values.firstWhere(
    (kind) => kind.name == value && kind != unknown,
    orElse: () => unknown,
  );
}

/// Where a work stands, the same for every tool.
enum WorkState {
  /// The server is making it: show a spinner and keep the list fresh.
  working,

  /// The user's turn: review, approve or choose.
  waiting,
  ready,

  /// The last step failed; its credits were refunded.
  failed
  ;

  static WorkState fromApi(String value) =>
      values.firstWhere((state) => state.name == value, orElse: () => ready);
}

class LibraryItem extends Equatable {
  const LibraryItem({
    required this.kind,
    required this.id,
    required this.title,
    required this.state,
    required this.createdAt,
    this.thumbnail,
    this.count,
    this.duration,
  });

  final WorkKind kind;
  final int id;
  final String title;
  final WorkState state;
  final DateTime createdAt;

  /// Signed, so it opens without a token. Null: show the tool's drawing.
  final Uri? thumbnail;

  /// What the work holds: a deck's slides, a film's scenes, a plan's posts,
  /// a shoot's photos.
  final int? count;

  /// An edited video's length.
  final Duration? duration;

  /// Kind and id together identify a work across the whole library.
  String get key => '${kind.name}:$id';

  @override
  List<Object?> get props => [
    kind,
    id,
    title,
    state,
    createdAt,
    thumbnail,
    count,
    duration,
  ];
}

class LibraryResults extends Equatable {
  const LibraryResults({required this.items, this.nextCursor});

  final List<LibraryItem> items;

  /// Pass back to get the next page. Null: this was the last one.
  final String? nextCursor;

  @override
  List<Object?> get props => [items, nextCursor];
}
