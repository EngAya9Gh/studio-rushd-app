import 'package:flutter/material.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';

/// Readex Pro for headings, IBM Plex Sans Arabic for everything else.
abstract final class AppTypography {
  static const String headingFamily = 'ReadexPro';
  static const String bodyFamily = 'IBMPlexSansArabic';

  static const TextTheme textTheme = TextTheme(
    displaySmall: _Heading(32, FontWeight.w500),
    headlineMedium: _Heading(28, FontWeight.w500),
    headlineSmall: _Heading(22, FontWeight.w500),
    titleLarge: _Heading(20, FontWeight.w500),
    titleMedium: _Heading(16, FontWeight.w600),
    titleSmall: _Heading(15, FontWeight.w600),
    bodyLarge: _Body(15, FontWeight.w400),
    bodyMedium: _Body(13, FontWeight.w400),
    bodySmall: _Body(12, FontWeight.w400, color: AppColors.inkMuted),
    labelLarge: _Body(15, FontWeight.w600),
    labelMedium: _Body(12, FontWeight.w600),
    labelSmall: _Body(11, FontWeight.w500),
  );
}

class _Heading extends TextStyle {
  const _Heading(double size, FontWeight weight)
    : super(
        fontFamily: AppTypography.headingFamily,
        fontSize: size,
        fontWeight: weight,
        height: 1.35,
        color: AppColors.ink,
      );
}

class _Body extends TextStyle {
  const _Body(double size, FontWeight weight, {Color color = AppColors.ink})
    : super(
        fontFamily: AppTypography.bodyFamily,
        fontSize: size,
        fontWeight: weight,
        height: 1.6,
        color: color,
      );
}
