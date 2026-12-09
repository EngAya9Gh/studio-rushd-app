import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';

/// 02 · الرئيسية: built in its own step. For now it proves sign-in works
/// and lets you sign out.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(l10n.appTitle, style: context.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.welcomeTitle, style: context.textTheme.displaySmall),
              const SizedBox(height: AppSpacing.xl),
              OutlinedButton(
                onPressed: () => context.read<SessionCubit>().signOut(),
                child: Text(l10n.signOut),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
