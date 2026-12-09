import 'package:flutter/material.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';

/// The reason a form was refused, in the user's language.
class FailureBanner extends StatelessWidget {
  const FailureBanner(this.failure, {this.message, super.key});

  final Failure failure;

  /// Overrides the generic text, for a screen that knows better.
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.lg),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.08),
          borderRadius: AppRadius.mdAll,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.error_outline, color: AppColors.error, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message ?? failure.localizedMessage(context.l10n),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
