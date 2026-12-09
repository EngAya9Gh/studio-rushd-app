import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:rushd_studio/core/bloc/app_bloc_observer.dart';
import 'package:rushd_studio/core/di/injection.dart';

/// Sets up error reporting, the BLoC observer and the dependency graph,
/// then runs the widget that [builder] returns.
Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Crash reporting (Crashlytics, Sentry...) plugs in here.
  FlutterError.onError = FlutterError.presentError;
  WidgetsBinding.instance.platformDispatcher.onError = (error, stackTrace) {
    log('Uncaught error', error: error, stackTrace: stackTrace, name: 'app');
    return true;
  };

  Bloc.observer = const AppBlocObserver();
  // Dates in Latin digits ("27 نوفمبر"), as the designs and the credit
  // balance show them. The plan lists the digit style as an open decision.
  DateFormat.useNativeDigitsByDefaultFor('ar', false);
  await configureDependencies();

  runApp(await builder());
}
