import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_labels.dart';

/// One work in the grid: its picture with type and state badges, then its
/// title and date.
class WorkTile extends StatelessWidget {
  const WorkTile({required this.item, required this.onTap, super.key});

  static const pictureHeight = 150.0;

  final LibraryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: pictureHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    WorkPicture(item: item, artWidth: 150),
                    PositionedDirectional(
                      top: 8,
                      start: 8,
                      child: _Badge(item.kind.label(l10n)),
                    ),
                    if (_stateBadge(context) case final badge?)
                      PositionedDirectional(top: 8, end: 8, child: badge),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelMedium?.copyWith(
                fontSize: 12.5,
                height: 1.55,
              ),
            ),
            Text(
              item.subtitle(l10n, now: DateTime.now()),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _stateBadge(BuildContext context) {
    final l10n = context.l10n;
    return switch (item.state) {
      WorkState.working => _Badge(l10n.stateWorking, busy: true),
      WorkState.waiting => _Badge(
        l10n.stateWaiting,
        background: AppColors.petrol,
        foreground: AppColors.paper,
      ),
      WorkState.failed => _Badge(
        l10n.stateFailed,
        background: AppColors.error,
        foreground: AppColors.paper,
      ),
      WorkState.ready => null,
    };
  }

  /// Height of a tile for the user's text size, so the grid never clips it.
  static double heightFor(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    return pictureHeight +
        6 +
        scaler.scale(12.5) * 1.55 +
        scaler.scale(11) * 1.55 +
        4;
  }
}

/// The work's own picture (signed link), or its tool's drawing.
class WorkPicture extends StatelessWidget {
  const WorkPicture({required this.item, required this.artWidth, super.key});

  final LibraryItem item;
  final double artWidth;

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: item.kind.artBackground,
      child: Center(child: ToolArt(item.kind.art, width: artWidth)),
    );
    final thumbnail = item.thumbnail;
    if (thumbnail == null) return fallback;
    return Image.network(
      thumbnail.toString(),
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      // Signed links last 12 to 18 hours: a refresh brings new ones.
      errorBuilder: (_, _, _) => fallback,
      frameBuilder: (_, child, frame, wasSynchronouslyLoaded) =>
          wasSynchronouslyLoaded || frame != null ? child : fallback,
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(
    this.text, {
    this.busy = false,
    this.background = const Color(0xEBFFFDF9),
    this.foreground = AppColors.petrol,
  });

  final String text;
  final bool busy;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (busy) ...[
          SizedBox.square(
            dimension: 9,
            child: CircularProgressIndicator(
              strokeWidth: 1.6,
              color: foreground,
            ),
          ),
          const SizedBox(width: 5),
        ],
        Text(
          text,
          style: context.textTheme.labelSmall?.copyWith(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: foreground,
          ),
        ),
      ],
    ),
  );
}
