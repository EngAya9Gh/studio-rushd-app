import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_typography.dart';
import 'package:rushd_studio/core/utils/credits_format.dart';
import 'package:rushd_studio/core/widgets/hexagon.dart';

/// Brand initial, greeting and name, and the credit balance.
/// [name] and [credits] are null while the first load runs.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.name,
    required this.credits,
    required this.onBrandTap,
    required this.onCreditsTap,
    super.key,
  });

  final String? name;
  final num? credits;
  final VoidCallback onBrandTap;
  final VoidCallback onCreditsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final initial = (name ?? '').characters.firstOrNull ?? '';
    final greeting = DateTime.now().hour < 12
        ? l10n.greetingMorning
        : l10n.greetingEvening;

    return Row(
      children: [
        Semantics(
          button: true,
          label: l10n.toolBrandTitle,
          excludeSemantics: true,
          child: GestureDetector(
            onTap: onBrandTap,
            child: Hexagon(
              width: 40,
              height: 44,
              color: const Color(0xFF0B4A52),
              child: Text(
                initial,
                style: const TextStyle(
                  fontFamily: AppTypography.headingFamily,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mintSoft,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: context.textTheme.bodySmall?.copyWith(height: 1.4),
              ),
              if (name case final name?)
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleMedium?.copyWith(height: 1.4),
                )
              else
                const _Placeholder(width: 110, height: 16),
            ],
          ),
        ),
        const SizedBox(width: 10),
        _CreditsChip(credits: credits, onTap: onCreditsTap),
      ],
    );
  }
}

class _CreditsChip extends StatelessWidget {
  const _CreditsChip({required this.credits, required this.onTap});

  final num? credits;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = credits == null ? '–' : formatCredits(credits!);
    return Semantics(
      button: true,
      label: l10n.creditsBalance(value),
      excludeSemantics: true,
      child: Material(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(12),
        shadowColor: const Color(0x0F0A2530),
        elevation: 1,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Hexagon(width: 10, height: 11, color: AppColors.seaGreen),
                const SizedBox(width: 6),
                Text(
                  value,
                  style: context.textTheme.labelLarge?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 6),
                Text(l10n.creditsLabel, style: context.textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    margin: const EdgeInsets.only(top: 4),
    decoration: BoxDecoration(
      color: AppColors.sandDeep,
      borderRadius: BorderRadius.circular(6),
    ),
  );
}
