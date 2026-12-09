import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/home/domain/usecases/get_home_overview.dart';
import 'package:rushd_studio/features/home/presentation/bloc/home_bloc.dart';

import '../../../helpers/home_fixtures.dart';

class _MockGetHomeOverview extends Mock implements GetHomeOverview {}

void main() {
  late _MockGetHomeOverview getOverview;
  late HomeBloc bloc;

  setUp(() {
    getOverview = _MockGetHomeOverview();
    bloc = HomeBloc(getOverview);
  });

  tearDown(() => bloc.close());

  test('loads the overview', () async {
    when(() => getOverview()).thenAnswer((_) async => const Ok(homeOverview));

    bloc.add(const HomeRequested());

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const HomeState(),
        const HomeState(status: HomeStatus.ready, overview: homeOverview),
      ]),
    );
  });

  test('a failed refresh keeps the data on screen', () async {
    when(() => getOverview()).thenAnswer((_) async => const Ok(homeOverview));
    bloc.add(const HomeRequested());
    await bloc.stream.firstWhere((state) => state.status == HomeStatus.ready);

    when(
      () => getOverview(),
    ).thenAnswer((_) async => const Err(NetworkFailure()));
    bloc.add(const HomeRefreshed());

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const HomeState(status: HomeStatus.refreshing, overview: homeOverview),
        const HomeState(
          status: HomeStatus.failure,
          overview: homeOverview,
          failure: NetworkFailure(),
        ),
      ]),
    );
  });

  test('drops a second request while one is running', () async {
    when(() => getOverview()).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return const Ok(homeOverview);
    });

    bloc
      ..add(const HomeRequested())
      ..add(const HomeRefreshed());
    await bloc.stream.firstWhere((state) => state.status == HomeStatus.ready);

    verify(() => getOverview()).called(1);
  });
}
