import 'package:rushd_studio/core/widgets/tool_art.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

/// Each tool's name and one-line promise, as the designs word them.
extension ToolNames on ToolKind {
  String title(AppLocalizations l10n) => switch (this) {
    ToolKind.deck => l10n.toolDeckTitle,
    ToolKind.post => l10n.toolPostTitle,
    ToolKind.shoot => l10n.toolShootTitle,
    ToolKind.video => l10n.toolVideoTitle,
    ToolKind.film => l10n.toolFilmTitle,
    ToolKind.plan => l10n.toolPlanTitle,
    ToolKind.catalog => l10n.toolCatalogTitle,
    ToolKind.brand => l10n.toolBrandTitle,
  };

  String promise(AppLocalizations l10n) => switch (this) {
    ToolKind.deck => l10n.toolDeckPromise,
    ToolKind.post => l10n.toolPostPromise,
    ToolKind.shoot => l10n.toolShootPromise,
    ToolKind.video => l10n.toolVideoPromise,
    ToolKind.film => l10n.toolFilmPromise,
    ToolKind.plan => l10n.toolPlanPromise,
    ToolKind.catalog => l10n.toolCatalogPromise,
    ToolKind.brand => l10n.toolBrandPromise,
  };
}
