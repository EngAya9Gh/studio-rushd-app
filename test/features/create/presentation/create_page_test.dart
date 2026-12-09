import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/create/presentation/cubit/create_cubit.dart';
import 'package:rushd_studio/features/create/presentation/pages/create_page.dart';
import 'package:rushd_studio/features/pricing/domain/usecases/get_prices.dart';

import '../../../helpers/price_fixtures.dart';
import '../../../helpers/pump_app.dart';

class _MockGetPrices extends Mock implements GetPrices {}

CreateCubit _loaded(CreateCubit cubit) {
  unawaited(cubit.loadPrices());
  return cubit;
}

void main() {
  for (final (name, size) in [
    ('iPhone 16', const Size(393, 852)),
    ('iPhone SE', const Size(375, 667)),
  ]) {
    testWidgets('Create lists every tool with its price on $name', (
      tester,
    ) async {
      tester.view
        ..physicalSize = size * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      final getPrices = _MockGetPrices();
      when(getPrices.call).thenAnswer((_) async => Ok(samplePrices));

      await tester.pumpApp(
        BlocProvider(
          create: (_) => _loaded(CreateCubit(getPrices)),
          child: const CreateView(),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('ماذا تريد أن تصنع؟'), findsOneWidget);
      expect(find.text('رصيدان'), findsOneWidget);
      expect(find.text('رصيد للشريحة'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('هويتي البصرية'), 200);
      expect(find.text('ابدأ هنا'), findsOneWidget);
    });
  }

  testWidgets('without prices the tools still show, with no numbers', (
    tester,
  ) async {
    final getPrices = _MockGetPrices();
    when(
      getPrices.call,
    ).thenAnswer((_) async => const Err(NetworkFailure()));

    await tester.pumpApp(
      BlocProvider(
        create: (_) => _loaded(CreateCubit(getPrices)),
        child: const CreateView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('منشور سوشيال'), findsOneWidget);
    expect(find.text('رصيدان'), findsNothing);
  });
}
