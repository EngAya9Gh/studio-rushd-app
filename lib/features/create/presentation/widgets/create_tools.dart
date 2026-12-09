import 'package:flutter/painting.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

/// The Create screen's groups, by what the user wants to do.
enum CreateGroup {
  social([ToolKind.post, ToolKind.plan]),
  sell([ToolKind.deck, ToolKind.shoot, ToolKind.catalog]),
  video([ToolKind.film, ToolKind.video]),
  brand([ToolKind.brand])
  ;

  const CreateGroup(this.tools);

  final List<ToolKind> tools;

  String title(AppLocalizations l10n) => switch (this) {
    social => l10n.createGroupSocial,
    sell => l10n.createGroupSell,
    video => l10n.createGroupVideo,
    brand => l10n.createGroupBrand,
  };
}

extension CreateToolDetails on ToolKind {
  /// The one-line summary under the tool's name on the Create screen.
  String summary(AppLocalizations l10n) => switch (this) {
    ToolKind.post => l10n.createPostSummary,
    ToolKind.plan => l10n.createPlanSummary,
    ToolKind.deck => l10n.createDeckSummary,
    ToolKind.shoot => l10n.createShootSummary,
    ToolKind.catalog => l10n.createCatalogSummary,
    ToolKind.film => l10n.createFilmSummary,
    ToolKind.video => l10n.createVideoSummary,
    ToolKind.brand => l10n.createBrandSummary,
  };

  /// Background behind the tool's drawing.
  Color get artBackground => switch (this) {
    ToolKind.post => AppColors.tintGreen,
    ToolKind.plan || ToolKind.brand => AppColors.tintMint,
    ToolKind.deck || ToolKind.video => AppColors.teal,
    ToolKind.shoot || ToolKind.film => AppColors.tintSky,
    ToolKind.catalog => AppColors.tintStone,
  };

  /// Whether the badge depends on a server price (vs. fixed wording).
  bool get isPriced => switch (this) {
    ToolKind.film || ToolKind.brand => false,
    _ => true,
  };

  /// The price badge, worded from the server's current prices. Null when
  /// there is nothing to show: never a guessed number.
  String? priceLabel(PriceList? prices, AppLocalizations l10n) {
    num? price(num? Function(PriceList p) read) =>
        prices == null ? null : read(prices);

    return switch (this) {
      ToolKind.post => price((p) => p.postImage)?.let(l10n.priceCredits),
      ToolKind.plan => switch (price((p) => p.plan)) {
        0 => l10n.pricePlanFree,
        final num credits => l10n.priceCredits(credits),
        null => null,
      },
      ToolKind.deck => price((p) => p.deckPerSlide)?.let(l10n.pricePerSlide),
      ToolKind.shoot => price((p) => p.productPhoto)?.let(l10n.pricePerPhoto),
      // Each step of a film has its own price, shown inside the tool.
      ToolKind.film => l10n.pricePerStep,
      ToolKind.brand => l10n.brandStartHere,
      // Prices start here; extras (AI backgrounds, short clips) cost more.
      ToolKind.catalog => price((p) => p.catalog)?.let(l10n.priceFrom),
      ToolKind.video => price((p) => p.videoEdit)?.let(l10n.priceFrom),
    };
  }
}

extension _Let on num {
  String let(String Function(num) wording) => wording(this);
}
