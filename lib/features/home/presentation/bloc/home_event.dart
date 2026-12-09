part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => const [];
}

/// The screen opened, or "retry" after a failure.
final class HomeRequested extends HomeEvent {
  const HomeRequested();
}

/// Pull to refresh: the current data stays on screen meanwhile.
final class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}
