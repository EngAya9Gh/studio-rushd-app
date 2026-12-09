import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_labels.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_tile.dart';

/// A work being made, or waiting for the user, above the grid.
class InProgressCard extends StatelessWidget {
  const InProgressCard({required this.item, required this.onTap, super.key});

  final LibraryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final working = item.state == WorkState.working;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x800A2530),
            offset: Offset(0, 12),
            blurRadius: 24,
            spreadRadius: -22,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: SizedBox.square(
                    dimension: 52,
                    child: WorkPicture(item: item, artWidth: 50),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${item.kind.label(l10n)}: ${item.title}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelMedium?.copyWith(
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        working
                            ? l10n.inProgressWorking
                            : l10n.inProgressWaiting,
                        style: context.textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
                        ),
                      ),
                      if (working) ...[
                        const SizedBox(height: 6),
                        const ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(3)),
                          child: LinearProgressIndicator(
                            minHeight: 4,
                            color: AppColors.seaGreen,
                            backgroundColor: AppColors.sandDeep,
                          ),
                        ),
                      ],
                    ],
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
