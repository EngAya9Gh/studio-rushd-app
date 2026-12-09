import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_theme.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

class RushdStudioApp extends StatelessWidget {
  const RushdStudioApp({
    required this.router,
    required this.startup,
    required this.session,
    super.key,
  });

  final GoRouter router;
  final StartupCubit startup;
  final SessionCubit session;

  static final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: startup),
        BlocProvider.value(value: session),
      ],
      child: MaterialApp.router(
        onGenerateTitle: (context) => context.l10n.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        scaffoldMessengerKey: _messengerKey,
        routerConfig: router,
        builder: (context, child) => BlocListener<SessionCubit, SessionState>(
          // When the server ends the session, say why on the sign-in screen.
          listenWhen: (previous, current) => current.endedBecause != null,
          listener: (context, state) => _messengerKey.currentState
            ?..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  ApiFailure(
                    code: state.endedBecause!,
                  ).localizedMessage(context.l10n),
                ),
              ),
            ),
          child: child,
        ),
      ),
    );
  }
}
