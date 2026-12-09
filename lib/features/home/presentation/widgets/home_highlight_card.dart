import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';

/// The card above the tools: today's post from the plan, or, for someone
/// with no brand yet, the invitation to create one.
class HomeHighlightCard extends StatelessWidget {
  const HomeHighlightCard._({
    required this.art,
    required this.caption,
    required this.title,
    required this.action,
    required this.onTap,
  });

  factory HomeHighlightCard.todayPost(
    BuildContext context,
    TodayPost post, {
    required VoidCallback onTap,
  }) {
    final l10n = context.l10n;
    return HomeHighlightCard._(
      art: ToolKind.post,
      caption: post.isReady ? l10n.todayPostReady : l10n.todayPostPending,
      title: post.topic,
      action: post.isReady ? l10n.todayPostPublish : l10n.todayPostDesign,
      onTap: onTap,
    );
  }

  factory HomeHighlightCard.createBrand(
    BuildContext context, {
    required VoidCallback onTap,
  }) {
    final l10n = context.l10n;
    return HomeHighlightCard._(
      art: ToolKind.brand,
      caption: l10n.noBrandCaption,
      title: l10n.noBrandTitle,
      action: l10n.noBrandAction,
      onTap: onTap,
    );
  }

  final ToolKind art;
  final String caption;
  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0D0A2530),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
          BoxShadow(
            color: Color(0x660A2530),
            offset: Offset(0, 12),
            blurRadius: 24,
            spreadRadius: -20,
          ),
        ],
      ),
      child: Material(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            constraints: const BoxConstraints(minHeight: 58),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B4A52),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ToolArt(art, width: 40),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        caption,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: AppColors.green,
                          fontWeight: FontWeight.w600,
                          height: 1.45,
                        ),
                      ),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelLarge?.copyWith(
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.petrol,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    action,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: AppColors.paper,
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
