part of 'home_bloc.dart';

enum HomeStatus { loading, refreshing, ready, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.overview,
    this.failure,
  });

  final HomeStatus status;

  /// Kept through refreshes and failed refreshes, so the screen never empties.
  final HomeOverview? overview;
  final Failure? failure;

  bool get isBusy =>
      status == HomeStatus.loading || status == HomeStatus.refreshing;

  HomeState copyWith({
    HomeStatus? status,
    HomeOverview? overview,
    Failure? failure,
  }) => HomeState(
    status: status ?? this.status,
    overview: overview ?? this.overview,
    failure: failure,
  );

  @override
  List<Object?> get props => [status, overview, failure];
}
