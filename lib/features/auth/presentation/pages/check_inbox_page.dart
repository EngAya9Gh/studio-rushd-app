import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/primary_button.dart';
import 'package:rushd_studio/features/auth/presentation/widgets/auth_scaffold.dart';

/// After sign-up: the account works once the emailed link is opened.
class CheckInboxPage extends StatelessWidget {
  const CheckInboxPage({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AuthScaffold(
      title: l10n.checkInboxTitle,
      children: [
        const Icon(
          Icons.mark_email_unread_outlined,
          size: 56,
          color: AppColors.seaGreen,
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.checkInboxBody(email),
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge?.copyWith(
            color: AppColors.inkSoft,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        PrimaryButton(
          label: l10n.signInButton,
          onPressed: () => context.go(AppRoutes.signIn),
        ),
      ],
    );
  }
}
