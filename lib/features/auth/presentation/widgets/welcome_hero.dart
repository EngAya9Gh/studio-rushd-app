import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_typography.dart';
import 'package:rushd_studio/core/widgets/rushd_logo.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';

/// The top of the Welcome screen: the studio's tools floating on petrol.
/// Laid out at the design's 390 px width and scaled to fit the space it
/// gets. The design's top 44 px (under the status bar) is left to the safe
/// area, so every position here is the design's minus 44.
class WelcomeHero extends StatelessWidget {
  const WelcomeHero({super.key});

  static const _designSize = Size(390, 504);

  static const _hexagons = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 44 390 504" fill="none">
<path d="M195 78 L372 180 V384 L195 486 L18 384 V180 Z" stroke="#7ED9C3" stroke-opacity="0.16" stroke-width="1.2"/>
<path d="M195 144 L315 213 V351 L195 420 L75 351 V213 Z" stroke="#7ED9C3" stroke-opacity="0.2" stroke-width="1.2"/>
</svg>''';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(44)),
        gradient: RadialGradient(
          center: Alignment(0, -0.2),
          radius: 1.1,
          colors: [
            Color(0xFF1A8080),
            Color(0xFF0C4E58),
            AppColors.petrolDeep,
            Color(0xFF041C26),
          ],
          stops: [0, 0.32, 0.66, 1],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: FittedBox(
          child: SizedBox.fromSize(
            size: _designSize,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: SvgPicture.string(
                    _hexagons,
                    excludeFromSemantics: true,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const RushdLogo(),
                      const SizedBox(width: 9),
                      Text(
                        l10n.appTitle,
                        style: const TextStyle(
                          fontFamily: AppTypography.headingFamily,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: AppColors.paper,
                        ),
                      ),
                    ],
                  ),
                ),
                _ToolCard(
                  kind: ToolKind.deck,
                  label: l10n.toolDeck,
                  rect: const Rect.fromLTWH(196, 68, 172, 138),
                  artWidth: 136,
                  degrees: 5,
                ),
                _ToolCard(
                  kind: ToolKind.post,
                  label: l10n.toolPost,
                  rect: const Rect.fromLTWH(12, 106, 128, 156),
                  artWidth: 144,
                  degrees: -6,
                ),
                _ToolCard(
                  kind: ToolKind.shoot,
                  label: l10n.toolShoot,
                  rect: const Rect.fromLTWH(128, 222, 168, 158),
                  artWidth: 156,
                  highlighted: true,
                ),
                _ToolCard(
                  kind: ToolKind.film,
                  label: l10n.toolFilm,
                  rect: const Rect.fromLTWH(258, 306, 118, 118),
                  artWidth: 106,
                  degrees: -4,
                ),
                _ToolCard(
                  kind: ToolKind.plan,
                  label: l10n.toolPlan,
                  rect: const Rect.fromLTWH(16, 324, 118, 118),
                  artWidth: 106,
                  degrees: 5,
                ),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Text(
                    l10n.welcomeMoreTools,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF9FCBC6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  const _ToolCard({
    required this.kind,
    required this.label,
    required this.rect,
    required this.artWidth,
    this.degrees = 0,
    this.highlighted = false,
  });

  final ToolKind kind;
  final String label;
  final Rect rect;
  final double artWidth;
  final double degrees;

  /// The light card in the middle of the design.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Positioned.fromRect(
      rect: rect,
      child: Transform.rotate(
        angle: degrees * math.pi / 180,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: highlighted
                ? const Color(0xFFDDF1EA)
                : AppColors.paper.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(highlighted ? 26 : 22),
            border: highlighted
                ? null
                : Border.all(color: AppColors.paper.withValues(alpha: 0.16)),
            // Only the solid card casts a shadow: under a see-through card
            // Flutter's shadow would show through it.
            boxShadow: highlighted
                ? const [
                    BoxShadow(
                      color: Color(0xA6000000),
                      offset: Offset(0, 34),
                      blurRadius: 50,
                      spreadRadius: -22,
                    ),
                  ]
                : null,
          ),
          child: OverflowBox(
            maxWidth: math.max(rect.width, artWidth),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ToolArt(kind, width: artWidth),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: AppTypography.bodyFamily,
                    fontSize: 12,
                    height: 1.6,
                    fontWeight: highlighted ? FontWeight.w600 : FontWeight.w400,
                    color: highlighted
                        ? AppColors.petrol
                        : const Color(0xFFE2F3EE),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
