import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';
import 'package:rushd_studio/features/home/domain/usecases/get_home_overview.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getOverview) : super(const HomeState()) {
    // One request at a time: taps and pulls while it runs are dropped.
    on<HomeEvent>(_onLoad, transformer: droppable());
  }

  final GetHomeOverview _getOverview;

  Future<void> _onLoad(HomeEvent event, Emitter<HomeState> emit) async {
    // With data on screen, keep showing it while reloading.
    emit(
      state.copyWith(
        status: state.overview == null
            ? HomeStatus.loading
            : HomeStatus.refreshing,
      ),
    );
    final result = await _getOverview();
    emit(
      result.fold(
        onErr: (failure) =>
            state.copyWith(status: HomeStatus.failure, failure: failure),
        onOk: (overview) =>
            HomeState(status: HomeStatus.ready, overview: overview),
      ),
    );
  }
}
