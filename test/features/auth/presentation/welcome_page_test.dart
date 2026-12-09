import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/features/auth/presentation/pages/welcome_page.dart';

import '../../../helpers/pump_app.dart';

void main() {
  for (final (name, size) in [
    ('iPhone 16', const Size(393, 852)),
    ('iPhone SE', const Size(375, 667)),
  ]) {
    testWidgets('Welcome fits on $name without overflow', (tester) async {
      tester.view
        ..physicalSize = size * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpApp(const WelcomePage());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('ابدأ مجاناً'), findsOneWidget);
      expect(find.text('لديّ حساب · تسجيل الدخول'), findsOneWidget);
      expect(find.text('صور المنتج'), findsOneWidget);
    });
  }
}
