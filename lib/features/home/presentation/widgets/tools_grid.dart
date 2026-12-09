import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_typography.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/core/widgets/tool_names.dart';

/// All eight tools, laid out as in the home design: the presentations
/// banner, two rows of two, and a row of three small ones.
class ToolsGrid extends StatelessWidget {
  const ToolsGrid({required this.onToolTap, super.key});

  final ValueChanged<ToolKind> onToolTap;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DeckBanner(onTap: () => onToolTap(ToolKind.deck)),
        const SizedBox(height: _gap),
        _EqualHeightRow(
          children: [
            Expanded(
              child: _ToolCard(
                kind: ToolKind.post,
                style: _CardStyle.mint,
                onTap: onToolTap,
              ),
            ),
            const SizedBox(width: _gap),
            Expanded(
              child: _ToolCard(
                kind: ToolKind.shoot,
                style: _CardStyle.sky,
                onTap: onToolTap,
              ),
            ),
          ],
        ),
        const SizedBox(height: _gap),
        _EqualHeightRow(
          children: [
            Expanded(
              child: _ToolCard(
                kind: ToolKind.film,
                style: _CardStyle.dark,
                onTap: onToolTap,
              ),
            ),
            const SizedBox(width: _gap),
            Expanded(
              child: _ToolCard(
                kind: ToolKind.plan,
                style: _CardStyle.paper,
                onTap: onToolTap,
              ),
            ),
          ],
        ),
        const SizedBox(height: _gap),
        _EqualHeightRow(
          children: [
            for (final (index, kind) in const [
              ToolKind.video,
              ToolKind.catalog,
              ToolKind.brand,
            ].indexed) ...[
              if (index > 0) const SizedBox(width: 8),
              Expanded(
                child: _SmallToolCard(kind: kind, onTap: onToolTap),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _DeckBanner extends StatelessWidget {
  const _DeckBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _Tappable(
      onTap: onTap,
      radius: 22,
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          // CSS: radial-gradient(120% 160% at 6% 10%) on a wide card.
          center: Alignment(-0.88, -0.8),
          radius: 2.6,
          colors: [
            Color(0xFF1A8080),
            Color(0xFF0C4E58),
            AppColors.petrolDeep,
            AppColors.petrolNight,
          ],
          stops: [0, 0.38, 0.72, 1],
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 106),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 16,
                  top: 12,
                  bottom: 12,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ToolKind.deck.title(l10n),
                      style: const TextStyle(
                        fontFamily: AppTypography.headingFamily,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: AppColors.paper,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ToolKind.deck.promise(l10n),
                      style: context.textTheme.bodySmall?.copyWith(
                        height: 1.7,
                        color: const Color(0xFFC9E4E0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsetsDirectional.only(end: 6),
              child: ToolArt(ToolKind.deck, width: 132),
            ),
          ],
        ),
      ),
    );
  }
}

enum _CardStyle {
  mint(Color(0xFFD7EFE6), AppColors.petrol, Color(0xFF2A4A52)),
  sky(AppColors.tintSky, AppColors.petrol, Color(0xFF2A4A52)),
  dark(null, AppColors.paper, Color(0xFFC9E4E0)),
  paper(AppColors.paper, AppColors.petrol, AppColors.inkSoft)
  ;

  const _CardStyle(this.background, this.title, this.body);

  /// Null: the dark gradient of the film card.
  final Color? background;
  final Color title;
  final Color body;

  BoxDecoration get decoration => switch (this) {
    dark => const BoxDecoration(
      gradient: LinearGradient(
        // CSS: linear-gradient(165deg, #12616A, #062F3A).
        begin: Alignment(-0.27, -1),
        end: Alignment(0.27, 1),
        colors: [Color(0xFF12616A), AppColors.petrolDeep],
      ),
    ),
    paper => const BoxDecoration(
      color: AppColors.paper,
      boxShadow: [
        BoxShadow(
          color: Color(0x660A2530),
          offset: Offset(0, 12),
          blurRadius: 24,
          spreadRadius: -20,
        ),
      ],
    ),
    _ => BoxDecoration(color: background),
  };
}

class _ToolCard extends StatelessWidget {
  const _ToolCard({
    required this.kind,
    required this.style,
    required this.onTap,
  });

  final ToolKind kind;
  final _CardStyle style;
  final ValueChanged<ToolKind> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _Tappable(
      onTap: () => onTap(kind),
      radius: 22,
      decoration: style.decoration,
      child: Container(
        constraints: const BoxConstraints(minHeight: 138),
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: ToolArt(kind, width: 104)),
            Text(
              kind.title(l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTypography.headingFamily,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: style.title,
              ),
            ),
            Text(
              kind.promise(l10n),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: style.body,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallToolCard extends StatelessWidget {
  const _SmallToolCard({required this.kind, required this.onTap});

  final ToolKind kind;
  final ValueChanged<ToolKind> onTap;

  @override
  Widget build(BuildContext context) {
    return _Tappable(
      onTap: () => onTap(kind),
      radius: 18,
      decoration: const BoxDecoration(color: AppColors.paper),
      child: Container(
        constraints: const BoxConstraints(minHeight: 86),
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ToolArt(kind, width: 70),
            const SizedBox(height: 2),
            Text(
              kind.title(context.l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelMedium?.copyWith(
                color: AppColors.petrol,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cards side by side share the height of the tallest, which grows with the
/// user's text size instead of clipping it.
class _EqualHeightRow extends StatelessWidget {
  const _EqualHeightRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
}

/// A rounded card that ripples on tap and reads as one button.
class _Tappable extends StatelessWidget {
  const _Tappable({
    required this.onTap,
    required this.radius,
    required this.decoration,
    required this.child,
  });

  final VoidCallback onTap;
  final double radius;
  final BoxDecoration decoration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: decoration.copyWith(borderRadius: borderRadius),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: ClipRRect(borderRadius: borderRadius, child: child),
        ),
      ),
    );
  }
}
