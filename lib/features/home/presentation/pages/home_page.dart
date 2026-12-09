import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';
import 'package:rushd_studio/core/widgets/coming_soon.dart';
import 'package:rushd_studio/features/home/presentation/bloc/home_bloc.dart';
import 'package:rushd_studio/features/home/presentation/widgets/home_header.dart';
import 'package:rushd_studio/features/home/presentation/widgets/home_highlight_card.dart';
import 'package:rushd_studio/features/home/presentation/widgets/tools_grid.dart';

/// 02 · الرئيسية: every tool in reach, with today's post above them.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<HomeBloc>()..add(const HomeRequested()),
    child: const HomeView(),
  );
}

class HomeView extends StatelessWidget {
  @visibleForTesting
  const HomeView({super.key});

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          // A failed refresh keeps the old data and says so briefly.
          listenWhen: (previous, current) =>
              current.status == HomeStatus.failure && current.overview != null,
          listener: (context, state) => ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(state.failure!.localizedMessage(l10n))),
            ),
          builder: (context, state) {
            final overview = state.overview;
            return RefreshIndicator(
              color: AppColors.petrol,
              onRefresh: () async {
                final bloc = context.read<HomeBloc>()
                  ..add(const HomeRefreshed());
                await bloc.stream.firstWhere((state) => !state.isBusy);
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                children: [
                  HomeHeader(
                    name: overview?.displayName,
                    credits: overview?.credits,
                    onBrandTap: context.showComingSoon,
                    onCreditsTap: () => context.go(AppRoutes.account),
                  ),
                  const SizedBox(height: _gap),
                  if (overview == null && state.status == HomeStatus.failure)
                    _LoadFailed(state.failure!)
                  else if (overview != null && overview.brand == null)
                    HomeHighlightCard.createBrand(
                      context,
                      onTap: context.showComingSoon,
                    )
                  else if (overview?.todayPost case final post?)
                    HomeHighlightCard.todayPost(
                      context,
                      post,
                      onTap: context.showComingSoon,
                    ),
                  const SizedBox(height: _gap),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.homeWhatToMake,
                          style: context.textTheme.titleMedium,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push(AppRoutes.create),
                        child: Text(l10n.homeAllTools),
                      ),
                    ],
                  ),
                  ToolsGrid(onToolTap: (_) => context.showComingSoon()),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// The first load failed: the tools still work, so only this card says so.
class _LoadFailed extends StatelessWidget {
  const _LoadFailed(this.failure);

  final Failure failure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              failure.localizedMessage(l10n),
              style: context.textTheme.bodyMedium,
            ),
          ),
          TextButton(
            onPressed: () =>
                context.read<HomeBloc>().add(const HomeRequested()),
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
