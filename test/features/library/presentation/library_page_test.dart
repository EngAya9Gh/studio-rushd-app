import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/domain/repositories/library_repository.dart';
import 'package:rushd_studio/features/library/domain/usecases/get_library_page.dart';
import 'package:rushd_studio/features/library/presentation/bloc/library_bloc.dart';
import 'package:rushd_studio/features/library/presentation/pages/library_page.dart';

import '../../../helpers/library_fixtures.dart';
import '../../../helpers/pump_app.dart';

class _Repository implements LibraryRepository {
  _Repository(this.items);

  final List<LibraryItem> items;

  @override
  Future<Result<LibraryResults>> fetchPage({
    Set<WorkKind> kinds = const {},
    String? cursor,
    int limit = 20,
  }) async => Ok(LibraryResults(items: items));
}

Future<void> _pump(WidgetTester tester, List<LibraryItem> items) =>
    tester.pumpApp(
      BlocProvider(
        create: (_) =>
            LibraryBloc(GetLibraryPage(_Repository(items)))
              ..add(const LibraryStarted()),
        child: const LibraryView(),
      ),
    );

void main() {
  for (final (name, size) in [
    ('iPhone 16', const Size(393, 852)),
    ('iPhone SE', const Size(375, 667)),
  ]) {
    testWidgets('works fit on $name', (tester) async {
      tester.view
        ..physicalSize = size * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await _pump(tester, [
        work(1, kind: WorkKind.film, state: WorkState.waiting, count: 6),
        work(2, count: 10),
        work(3, kind: WorkKind.post),
        work(4, kind: WorkKind.video),
      ]);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('أعمالي'), findsOneWidget);
      expect(find.text('بانتظار مراجعتك لتكمل'), findsOneWidget);
      expect(find.text('دورك'), findsOneWidget);
      expect(find.text('عمل 2'), findsOneWidget);
    });
  }

  testWidgets('a work being made shows its badge', (tester) async {
    await _pump(tester, [work(1, state: WorkState.working)]);
    // Spinners never settle: pump a few frames instead.
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('يُصنع'), findsOneWidget);
    expect(find.text('يُصنع الآن، وسنُعلمك حين يجهز'), findsOneWidget);
  });

  testWidgets('with no works, invites to make the first', (tester) async {
    await _pump(tester, const []);
    await tester.pumpAndSettle();

    expect(find.text('لم تصنع شيئاً بعد'), findsOneWidget);
    expect(find.text('اصنع أول عمل'), findsOneWidget);
  });
}
