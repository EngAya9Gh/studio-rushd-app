import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/rushd_logo.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';

/// Shown while the server settings load, with a retry if they can't.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.petrolDeep,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const RushdLogo(size: 72),
                  const SizedBox(height: AppSpacing.xl),
                  BlocBuilder<StartupCubit, StartupState>(
                    builder: (context, state) => switch (state) {
                      StartupFailed(:final failure) => _Failed(
                        message: failure.localizedMessage(context.l10n),
                      ),
                      _ => const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: AppColors.mint,
                        ),
                      ),
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Failed extends StatelessWidget {
  const _Failed({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge?.copyWith(color: AppColors.paper),
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          onPressed: () => context.read<StartupCubit>().load(),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.mint,
            foregroundColor: AppColors.petrol,
          ),
          child: Text(context.l10n.retry),
        ),
      ],
    );
  }
}
