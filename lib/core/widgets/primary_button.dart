import 'package:flutter/material.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';

/// The designs' main action: full width, 52 px, petrol, with a soft shadow.
/// While [loading] it shows a spinner and ignores taps.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.loading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: AppRadius.lgAll,
        boxShadow: [
          BoxShadow(
            color: Color(0xCC00384D),
            offset: Offset(0, 14),
            blurRadius: 26,
            spreadRadius: -16,
          ),
        ],
      ),
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        style: loading
            ? FilledButton.styleFrom(
                disabledBackgroundColor: AppColors.petrol,
                disabledForegroundColor: AppColors.paper,
              )
            : null,
        child: loading
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppColors.paper,
                ),
              )
            : Text(label),
      ),
    );
  }
}
