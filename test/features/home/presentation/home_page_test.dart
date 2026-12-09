import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rushd_studio/app/shell/rushd_tab_bar.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/home/domain/usecases/get_home_overview.dart';
import 'package:rushd_studio/features/home/presentation/bloc/home_bloc.dart';
import 'package:rushd_studio/features/home/presentation/pages/home_page.dart';

import '../../../helpers/home_fixtures.dart';
import '../../../helpers/pump_app.dart';

class _MockGetHomeOverview extends Mock implements GetHomeOverview {}

void main() {
  for (final (name, size) in [
    ('iPhone 16', const Size(393, 852)),
    ('iPhone SE', const Size(375, 667)),
  ]) {
    testWidgets('Home and the tab bar fit on $name', (tester) async {
      tester.view
        ..physicalSize = size * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      final getOverview = _MockGetHomeOverview();
      when(getOverview.call).thenAnswer((_) async => const Ok(homeOverview));

      await tester.pumpApp(
        Scaffold(
          extendBody: true,
          // BlocProvider closes the bloc with the screen, inside the test's
          // fake clock; closing it in addTearDown would hang.
          body: BlocProvider(
            create: (_) => HomeBloc(getOverview)..add(const HomeRequested()),
            child: const HomeView(),
          ),
          bottomNavigationBar: RushdTabBar(
            currentIndex: 0,
            onSelect: (_) {},
            onCreate: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('رِواء للعناية'), findsOneWidget);
      expect(find.text('86'), findsOneWidget);
      expect(find.text('سيروم الترطيب وصل'), findsOneWidget);
      expect(find.text('العروض التقديمية'), findsOneWidget);
      expect(find.text('إنشاء'), findsOneWidget);
    });
  }
}
