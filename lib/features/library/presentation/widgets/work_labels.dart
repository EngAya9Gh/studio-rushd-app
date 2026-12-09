import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

extension WorkKindLabels on WorkKind {
  /// The badge on a work's picture: «فيلم»، «عرض».
  String label(AppLocalizations l10n) => switch (this) {
    WorkKind.film => l10n.workFilm,
    WorkKind.deck => l10n.workDeck,
    WorkKind.post => l10n.workPost,
    WorkKind.shoot => l10n.workShoot,
    WorkKind.plan => l10n.workPlan,
    WorkKind.catalog => l10n.workCatalog,
    WorkKind.video => l10n.workVideo,
    WorkKind.unknown => l10n.workOther,
  };

  /// The filter chip: «أفلام»، «عروض».
  String filterLabel(AppLocalizations l10n) => switch (this) {
    WorkKind.film => l10n.filterFilms,
    WorkKind.deck => l10n.filterDecks,
    WorkKind.post => l10n.filterPosts,
    WorkKind.shoot => l10n.filterShoots,
    WorkKind.plan => l10n.filterPlans,
    WorkKind.catalog => l10n.filterCatalogs,
    WorkKind.video => l10n.filterVideos,
    WorkKind.unknown => l10n.workOther,
  };

  ToolKind get art => switch (this) {
    WorkKind.film => ToolKind.film,
    WorkKind.deck || WorkKind.unknown => ToolKind.deck,
    WorkKind.post => ToolKind.post,
    WorkKind.shoot => ToolKind.shoot,
    WorkKind.plan => ToolKind.plan,
    WorkKind.catalog => ToolKind.catalog,
    WorkKind.video => ToolKind.video,
  };

  Color get artBackground => switch (this) {
    WorkKind.deck || WorkKind.video || WorkKind.unknown => AppColors.teal,
    WorkKind.catalog || WorkKind.post => AppColors.tintGreen,
    WorkKind.film || WorkKind.shoot => AppColors.tintSky,
    WorkKind.plan => AppColors.tintMint,
  };
}

extension LibraryItemLabels on LibraryItem {
  /// «اليوم · 10 شرائح», «27 نوفمبر · 0:48».
  String subtitle(AppLocalizations l10n, {required DateTime now}) {
    final date = _dateLabel(l10n, now);
    final detail = switch ((kind, count, duration)) {
      (_, _, final Duration length) => _clock(length),
      (WorkKind.deck, final int n, _) => l10n.countSlides(n),
      (WorkKind.film, final int n, _) => l10n.countScenes(n),
      (WorkKind.plan, final int n, _) => l10n.countPosts(n),
      (WorkKind.shoot, final int n, _) => l10n.countPhotos(n),
      _ => null,
    };
    return detail == null ? date : '$date · $detail';
  }

  String _dateLabel(AppLocalizations l10n, DateTime now) {
    final local = createdAt.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    final today = DateTime(now.year, now.month, now.day);
    return switch (today.difference(day).inDays) {
      0 => l10n.today,
      1 => l10n.yesterday,
      _ when local.year == now.year => DateFormat(
        'd MMMM',
        l10n.localeName,
      ).format(local),
      _ => DateFormat('d MMMM y', l10n.localeName).format(local),
    };
  }

  static String _clock(Duration length) {
    final seconds = length.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '${length.inMinutes}:$seconds';
  }
}
