import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/features/home/presentation/pages/home_page.dart';

@lazySingleton
class AppRouter {
  late final GoRouter config = GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: kDebugMode,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (_, _) => const HomePage(),
      ),
    ],
  );
}
