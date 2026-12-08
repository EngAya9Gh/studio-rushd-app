import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/features/home/presentation/pages/home_page.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('HomePage shows the Arabic tagline in RTL', (tester) async {
    await tester.pumpApp(const HomePage());

    expect(find.text('استوديو علامتك، في جيبك'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );
  });
}
