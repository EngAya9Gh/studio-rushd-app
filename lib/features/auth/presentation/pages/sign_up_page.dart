import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/primary_button.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/validators.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/failure_banner.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/labeled_field.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<SignUpCubit>(),
    child: const _SignUpView(),
  );
}

class _SignUpView extends StatefulWidget {
  const _SignUpView();

  @override
  State<_SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<_SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();
  final _company = TextEditingController();

  @override
  void dispose() {
    for (final controller in [_name, _email, _password, _phone, _company]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(
      context.read<SignUpCubit>().submit(
        Registration(
          email: _email.text,
          password: _password.text,
          name: _name.text,
          phone: _phone.text,
          company: _company.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final welcomeCredits = switch (context.read<StartupCubit>().state) {
      StartupReady(:final config) when config.welcomeCredits > 0 =>
        config.welcomeCredits,
      _ => null,
    };

    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (previous, current) => current.status == SubmitStatus.success,
      listener: (context, state) => context.go(
        Uri(
          path: AppRoutes.checkInbox,
          queryParameters: {'email': _email.text.trim()},
        ).toString(),
      ),
      child: AuthScaffold(
        title: l10n.signUpTitle,
        subtitle: welcomeCredits == null
            ? null
            : l10n.signUpSubtitle('$welcomeCredits'),
        children: [
          Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabeledField(
                    label: l10n.nameLabel,
                    controller: _name,
                    optional: true,
                    keyboardType: TextInputType.name,
                    autofillHints: const [AutofillHints.name],
                  ),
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
                    isNew: true,
                    validator: (value) =>
                        AuthValidators.newPassword(value, l10n),
                  ),
                  LabeledField(
                    label: l10n.phoneLabel,
                    controller: _phone,
                    optional: true,
                    keyboardType: TextInputType.phone,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    textDirection: TextDirection.ltr,
                    validator: (value) =>
                        AuthValidators.optionalPhone(value, l10n),
                  ),
                  LabeledField(
                    label: l10n.companyLabel,
                    controller: _company,
                    optional: true,
                    autofillHints: const [AutofillHints.organizationName],
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.failure case final failure?)
                  FailureBanner(
                    failure,
                    message:
                        failure is ApiFailure &&
                            failure.code == ApiErrorCode.alreadyExists
                        ? l10n.emailAlreadyRegistered
                        : null,
                  ),
                PrimaryButton(
                  label: l10n.signUpButton,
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
              Text(l10n.haveAccountPrompt, style: context.textTheme.bodyMedium),
              TextButton(
                onPressed: () => context.pushReplacement(AppRoutes.signIn),
                child: Text(l10n.signInLink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
