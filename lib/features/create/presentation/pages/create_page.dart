import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_typography.dart';
import 'package:rushd_studio/core/widgets/coming_soon.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/core/widgets/tool_names.dart';
import 'package:rushd_studio/features/create/presentation/cubit/create_cubit.dart';
import 'package:rushd_studio/features/create/presentation/widgets/create_tools.dart';

/// 03 · إنشاء: every tool, grouped by purpose, with what it makes and what
/// it costs. Opened by the Create button in the middle of the tab bar.
class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) {
      final cubit = getIt<CreateCubit>();
      unawaited(cubit.loadPrices());
      return cubit;
    },
    child: const CreateView(),
  );
}

class CreateView extends StatelessWidget {
  @visibleForTesting
  const CreateView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          children: [
            const _Header(),
            Expanded(
              child: BlocBuilder<CreateCubit, CreateState>(
                builder: (context, state) => ListView(
                  padding: EdgeInsets.fromLTRB(
                    14,
                    10,
                    14,
                    20 + MediaQuery.paddingOf(context).bottom,
                  ),
                  children: [
                    for (final group in CreateGroup.values) ...[
                      _GroupTitle(group.title(context.l10n)),
                      _GroupCard(group: group, state: state),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        gradient: RadialGradient(
          // CSS: radial-gradient(130% 180% at 8% 0%) on a wide header.
          center: Alignment(-0.84, -1),
          radius: 3,
          colors: [
            Color(0xFF17787A),
            AppColors.teal,
            AppColors.petrolDeep,
            AppColors.petrolNight,
          ],
          stops: [0, 0.36, 0.7, 1],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeWhatToMake,
                      style: const TextStyle(
                        fontFamily: AppTypography.headingFamily,
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: AppColors.paper,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.createSubtitle,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFFC9E4E0),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Material(
                color: AppColors.sand.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(13),
                child: InkWell(
                  onTap: () => context.pop(),
                  borderRadius: BorderRadius.circular(13),
                  child: Semantics(
                    button: true,
                    label: l10n.close,
                    excludeSemantics: true,
                    child: SizedBox.square(
                      dimension: 38,
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/close.svg',
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(
                            AppColors.sand,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.green,
        ),
      ),
    ),
  );
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.group, required this.state});

  final CreateGroup group;
  final CreateState state;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0A2530),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
          BoxShadow(
            color: Color(0x660A2530),
            offset: Offset(0, 12),
            blurRadius: 26,
            spreadRadius: -22,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (final (index, tool) in group.tools.indexed) ...[
              if (index > 0)
                const Divider(indent: 10, endIndent: 10, height: 1),
              _ToolRow(tool: tool, state: state),
            ],
          ],
        ),
      ),
    );
  }
}

class _ToolRow extends StatelessWidget {
  const _ToolRow({required this.tool, required this.state});

  final ToolKind tool;
  final CreateState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final price = tool.priceLabel(state.prices, l10n);
    final waitingForPrice =
        tool.isPriced && state.status == PricesStatus.loading;

    return InkWell(
      onTap: context.showComingSoon,
      child: Container(
        constraints: const BoxConstraints(minHeight: 66),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tool.artBackground,
                borderRadius: BorderRadius.circular(14),
              ),
              child: ToolArt(tool, width: 54),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tool.title(l10n),
                    style: context.textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  Text(
                    tool.summary(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontSize: 11.5,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            if (price != null || waitingForPrice) ...[
              const SizedBox(width: 10),
              _PriceBadge(price),
            ],
          ],
        ),
      ),
    );
  }
}

/// Shows the price, or an empty pill of the same look while it loads.
class _PriceBadge extends StatelessWidget {
  const _PriceBadge(this.label);

  final String? label;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 44, minHeight: 20),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: AppColors.tintMint,
      borderRadius: BorderRadius.circular(8),
    ),
    child: label == null
        ? null
        : Text(
            label!,
            style: context.textTheme.labelSmall?.copyWith(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF00584F),
            ),
          ),
  );
}
