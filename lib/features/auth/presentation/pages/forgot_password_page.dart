import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/primary_button.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/validators.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/failure_banner.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/labeled_field.dart';

/// Sends the reset link. The reset itself happens on the website.
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ForgotPasswordCubit>(),
    child: const _ForgotPasswordView(),
  );
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(context.read<ForgotPasswordCubit>().submit(_email.text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AuthScaffold(
      title: l10n.forgotTitle,
      subtitle: l10n.forgotSubtitle,
      children: [
        BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
          builder: (context, state) {
            if (state.status == SubmitStatus.success) {
              return Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: const BoxDecoration(
                  color: AppColors.tintMint,
                  borderRadius: AppRadius.lgAll,
                ),
                child: Text(
                  l10n.forgotSent,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: AppColors.petrol,
                  ),
                ),
              );
            }
            return Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabeledField(
                    label: l10n.emailLabel,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textDirection: TextDirection.ltr,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    validator: (value) => AuthValidators.email(value, l10n),
                  ),
                  if (state.failure case final failure?) FailureBanner(failure),
                  PrimaryButton(
                    label: l10n.forgotButton,
                    loading: state.status.isSubmitting,
                    onPressed: _submit,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
