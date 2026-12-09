import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/primary_button.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/sign_in_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/validators.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/failure_banner.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/labeled_field.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<SignInCubit>(),
    child: const _SignInView(),
  );
}

class _SignInView extends StatefulWidget {
  const _SignInView();

  @override
  State<_SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<_SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(
      context.read<SignInCubit>().submit(
        email: _email.text,
        password: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<SignInCubit, SignInState>(
      listenWhen: (previous, current) => current.status == SubmitStatus.success,
      listener: (context, state) {
        if (state.result?.deletionCancelled ?? false) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.accountKept)));
        }
        // The router moves on to the home screen.
        context.read<SessionCubit>().signedIn();
      },
      child: AuthScaffold(
        title: l10n.signInTitle,
        subtitle: l10n.signInSubtitle,
        children: [
          Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabeledField(
                    label: l10n.emailLabel,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textDirection: TextDirection.ltr,
                    validator: (value) => AuthValidators.email(value, l10n),
                  ),
                  PasswordField(
                    label: l10n.passwordLabel,
                    controller: _password,
                    validator: (value) => AuthValidators.password(value, l10n),
                    onSubmitted: (_) => _submit(),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => context.push(AppRoutes.forgotPassword),
              child: Text(l10n.forgotPasswordLink),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          BlocBuilder<SignInCubit, SignInState>(
            builder: (context, state) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.failure case final failure?) FailureBanner(failure),
                PrimaryButton(
                  label: l10n.signInButton,
                  loading: state.status.isSubmitting,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.noAccountPrompt, style: context.textTheme.bodyMedium),
              TextButton(
                onPressed: () => context.pushReplacement(AppRoutes.signUp),
                child: Text(l10n.createAccountLink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
