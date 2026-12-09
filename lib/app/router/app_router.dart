import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/app/router/streams_listenable.dart';
import 'package:rushd_studio/app/shell/app_shell.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/widgets/coming_soon.dart';
import 'package:rushd_studio/features/account/presentation/pages/account_page.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/pages/check_inbox_page.dart';
import 'package:rushd_studio/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:rushd_studio/features/auth/presentation/pages/sign_in_page.dart';
import 'package:rushd_studio/features/auth/presentation/pages/sign_up_page.dart';
import 'package:rushd_studio/features/auth/presentation/pages/welcome_page.dart';
import 'package:rushd_studio/features/create/presentation/pages/create_page.dart';
import 'package:rushd_studio/features/home/presentation/pages/home_page.dart';
import 'package:rushd_studio/features/library/presentation/pages/library_page.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';
import 'package:rushd_studio/features/startup/presentation/pages/splash_page.dart';
import 'package:rushd_studio/features/startup/presentation/pages/update_required_page.dart';

/// Screens follow the app's state, not the other way round: when the
/// settings load, the session ends or an update is required, the redirect
/// below sends the user to the right place.
@lazySingleton
class AppRouter {
  AppRouter(this._startup, this._session);

  final StartupCubit _startup;
  final SessionCubit _session;

  late final GoRouter config = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: StreamsListenable([_startup.stream, _session.stream]),
    redirect: _redirect,
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashPage()),
      GoRoute(
        path: AppRoutes.update,
        builder: (_, _) => const UpdateRequiredPage(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (_, _) => const WelcomePage(),
        routes: [
          GoRoute(
            path: 'sign-in',
            builder: (_, _) => const SignInPage(),
            routes: [
              GoRoute(
                path: 'forgot',
                builder: (_, _) => const ForgotPasswordPage(),
              ),
            ],
          ),
          GoRoute(path: 'sign-up', builder: (_, _) => const SignUpPage()),
          GoRoute(
            path: 'check-inbox',
            builder: (_, state) => CheckInboxPage(
              email: state.uri.queryParameters['email'] ?? '',
            ),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (_, _) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.library,
                builder: (_, _) => const LibraryPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.plan,
                builder: (context, _) =>
                    ComingSoonPage(title: context.l10n.tabPlan),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (_, _) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.create,
        // Slides up over the tabs, like the design's sheet.
        pageBuilder: (_, _) =>
            const MaterialPage(fullscreenDialog: true, child: CreatePage()),
      ),
    ],
  );

  String? _redirect(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;
    String? stayOr(String target) => location == target ? null : target;

    return switch ((_startup.state, _session.state.status)) {
      (StartupLoading() || StartupFailed(), _) => stayOr(AppRoutes.splash),
      (StartupUpdateRequired(), _) => stayOr(AppRoutes.update),
      (StartupReady(), SessionStatus.unknown) => stayOr(AppRoutes.splash),
      (StartupReady(), SessionStatus.signedOut) =>
        AppRoutes.isSignedOutOnly(location) ? null : AppRoutes.welcome,
      (StartupReady(), SessionStatus.signedIn) =>
        AppRoutes.isSignedOutOnly(location) ||
                location == AppRoutes.splash ||
                location == AppRoutes.update
            ? AppRoutes.home
            : null,
    };
  }
}
