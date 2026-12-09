import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_typography.dart';
import 'package:rushd_studio/core/widgets/coming_soon.dart';
import 'package:rushd_studio/core/widgets/primary_button.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/presentation/bloc/library_bloc.dart';
import 'package:rushd_studio/features/library/presentation/widgets/in_progress_card.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_labels.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_tile.dart';

/// 12 · أعمالي: everything the user made, newest first.
class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<LibraryBloc>()..add(const LibraryStarted()),
    child: const _PollWhileVisible(child: LibraryView()),
  );
}

class LibraryView extends StatelessWidget {
  @visibleForTesting
  const LibraryView({super.key});

  /// The filter chips: every kind, then the kinds the app knows.
  static const filters = <WorkKind?>[
    null,
    WorkKind.film,
    WorkKind.deck,
    WorkKind.post,
    WorkKind.shoot,
    WorkKind.plan,
    WorkKind.video,
    WorkKind.catalog,
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          children: [
            const _Header(),
            Expanded(
              child: BlocBuilder<LibraryBloc, LibraryState>(
                builder: (context, state) => switch (state) {
                  LibraryState(status: LibraryStatus.loading) =>
                    const _Placeholders(),
                  LibraryState(status: LibraryStatus.failure, items: []) =>
                    _LoadFailed(state),
                  LibraryState(items: []) => _Empty(
                    filtered: state.filter != null,
                  ),
                  _ => _Works(state),
                },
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
    final selected = context.select<LibraryBloc, WorkKind?>(
      (bloc) => bloc.state.filter,
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        gradient: RadialGradient(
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
          padding: const EdgeInsets.only(top: 4, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.tabLibrary,
                    style: const TextStyle(
                      fontFamily: AppTypography.headingFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.paper,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 32,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: LibraryView.filters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, index) {
                    final kind = LibraryView.filters[index];
                    return _FilterChip(
                      label: kind?.filterLabel(l10n) ?? l10n.filterAll,
                      selected: kind == selected,
                      onTap: () => context.read<LibraryBloc>().add(
                        LibraryFilterChanged(kind),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    child: Material(
      color: selected
          ? AppColors.paper
          : AppColors.sand.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11),
          child: Center(
            child: Text(
              label,
              style: context.textTheme.labelMedium?.copyWith(
                color: selected ? AppColors.petrol : const Color(0xFFE2F3EE),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Works extends StatelessWidget {
  const _Works(this.state);

  final LibraryState state;

  static const _side = 16.0;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LibraryBloc>();
    final inProgress = state.filter == null
        ? state.items
              .where(
                (item) =>
                    item.state == WorkState.working ||
                    item.state == WorkState.waiting,
              )
              .take(3)
              .toList()
        : const <LibraryItem>[];

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 500) {
          bloc.add(const LibraryNextPageRequested());
        }
        return false;
      },
      child: RefreshIndicator(
        color: AppColors.petrol,
        onRefresh: () async {
          bloc.add(const LibraryRefreshed());
          await bloc.stream.firstWhere(
            (state) => state.status != LibraryStatus.loading,
          );
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (inProgress.isNotEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(_side, 14, _side, 0),
                sliver: SliverList.separated(
                  itemCount: inProgress.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) => InProgressCard(
                    item: inProgress[index],
                    onTap: context.showComingSoon,
                  ),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(_side, 14, _side, 0),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 10,
                  mainAxisExtent: WorkTile.heightFor(context),
                ),
                itemCount: state.items.length,
                itemBuilder: (context, index) => WorkTile(
                  item: state.items[index],
                  onTap: context.showComingSoon,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 16,
                  bottom: 16 + MediaQuery.paddingOf(context).bottom,
                ),
                child: state.loadingMore
                    ? const Center(
                        child: SizedBox.square(
                          dimension: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: AppColors.petrol,
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grey tiles while the first page loads.
class _Placeholders extends StatelessWidget {
  const _Placeholders();

  @override
  Widget build(BuildContext context) => GridView.builder(
    physics: const NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 14,
      crossAxisSpacing: 10,
      mainAxisExtent: WorkTile.heightFor(context),
    ),
    itemCount: 6,
    itemBuilder: (_, _) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: WorkTile.pictureHeight,
          decoration: BoxDecoration(
            color: AppColors.sandDeep,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 8),
        FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: 0.7,
          child: Container(
            height: 12,
            decoration: BoxDecoration(
              color: AppColors.sandDeep,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Empty extends StatelessWidget {
  const _Empty({required this.filtered});

  /// No works of the chosen kind, rather than none at all.
  final bool filtered;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        24,
        40,
        24,
        24 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        const Center(child: ToolArt(ToolKind.deck, width: 160)),
        const SizedBox(height: 16),
        Text(
          filtered ? l10n.libraryEmptyFiltered : l10n.libraryEmptyTitle,
          textAlign: TextAlign.center,
          style: context.textTheme.titleMedium,
        ),
        if (!filtered) ...[
          const SizedBox(height: 6),
          Text(
            l10n.libraryEmptyBody,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.inkSoft,
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.libraryEmptyAction,
            onPressed: () => context.push(AppRoutes.create),
          ),
        ],
      ],
    );
  }
}

class _LoadFailed extends StatelessWidget {
  const _LoadFailed(this.state);

  final LibraryState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.failure?.localizedMessage(l10n) ?? l10n.errorUnknown,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.read<LibraryBloc>().add(
                LibraryFilterChanged(state.filter),
              ),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tells the bloc whether the list is on screen: its tab is the open one
/// and the app is in the foreground. The bloc polls only then.
class _PollWhileVisible extends StatefulWidget {
  const _PollWhileVisible({required this.child});

  final Widget child;

  @override
  State<_PollWhileVisible> createState() => _PollWhileVisibleState();
}

class _PollWhileVisibleState extends State<_PollWhileVisible> {
  late final AppLifecycleListener _lifecycle;
  bool _tabShown = true;
  bool _appShown = true;
  bool? _reported;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onShow: () => _update(appShown: true),
      onHide: () => _update(appShown: false),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Tabs kept alive but hidden have their tickers muted.
    _update(tabShown: TickerMode.of(context));
  }

  void _update({bool? tabShown, bool? appShown}) {
    _tabShown = tabShown ?? _tabShown;
    _appShown = appShown ?? _appShown;
    final visible = _tabShown && _appShown;
    if (visible == _reported) return;
    _reported = visible;
    context.read<LibraryBloc>().add(LibraryVisibilityChanged(visible: visible));
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
