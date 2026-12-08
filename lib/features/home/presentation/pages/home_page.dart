import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(context.l10n.appTitle, style: context.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.l10n.homeTagline,
                style: context.textTheme.displaySmall,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(context.l10n.homeIntro, style: context.textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
