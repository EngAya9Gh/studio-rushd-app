import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/theme/app_theme.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

extension PumpApp on WidgetTester {
  /// Pumps [widget] inside the app's theme, Arabic locale and RTL.
  Future<void> pumpApp(Widget widget) => pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: widget,
    ),
  );
}
