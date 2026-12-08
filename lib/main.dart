import 'package:rushd_studio/app/app.dart';
import 'package:rushd_studio/app/router/app_router.dart';
import 'package:rushd_studio/bootstrap.dart';
import 'package:rushd_studio/core/di/injection.dart';

Future<void> main() =>
    bootstrap(() => RushdStudioApp(router: getIt<AppRouter>().config));
