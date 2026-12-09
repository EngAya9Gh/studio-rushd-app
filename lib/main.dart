import 'dart:async';

import 'package:rushd_studio/app/app.dart';
import 'package:rushd_studio/app/router/app_router.dart';
import 'package:rushd_studio/bootstrap.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';

Future<void> main() => bootstrap(() {
  final startup = getIt<StartupCubit>();
  final session = getIt<SessionCubit>();
  // Both run while the splash shows; the router follows their states.
  unawaited(startup.load());
  unawaited(session.restore());
  return RushdStudioApp(
    router: getIt<AppRouter>().config,
    startup: startup,
    session: session,
  );
});
