import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/di/injection.config.dart';

/// The app's service locator. Resolve from it only at composition roots
/// (bootstrap, routes, `BlocProvider.create`), never deep inside widgets.
final GetIt getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() => getIt.init();
