import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/widgets/hexagon.dart';

/// The designs' bottom bar: four tabs and, in the middle, the raised
/// hexagonal "Create" button that opens every tool.
class RushdTabBar extends StatelessWidget {
  const RushdTabBar({
    required this.currentIndex,
    required this.onSelect,
    required this.onCreate,
    super.key,
  });

  /// 0 home, 1 library, 2 plan, 3 account.
  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onCreate;

  /// How far the Create button rises above the bar.
  static const raise = 20.0;
  static const _barTop = 10.0;
  static const _itemHeight = 52.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final barHeight =
        _barTop + _itemHeight + (bottomInset > 10 ? bottomInset : 10);

    Widget tab(int index, String icon, String label) => Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: raise + _barTop),
        child: _TabItem(
          icon: icon,
          label: label,
          selected: currentIndex == index,
          onTap: () => onSelect(index),
        ),
      ),
    );

    return Semantics(
      container: true,
      label: l10n.navigationLabel,
      child: SizedBox(
        height: raise + barHeight,
        child: Stack(
          children: [
            const Positioned.fill(
              top: raise,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  tab(0, 'home', l10n.tabHome),
                  tab(1, 'library', l10n.tabLibrary),
                  _CreateButton(onTap: onCreate),
                  tab(2, 'plan', l10n.tabPlan),
                  tab(3, 'account', l10n.tabAccount),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.petrol : AppColors.inkMuted;
    return Center(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: Material(
          color: selected ? AppColors.tintMint : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: 68,
              height: 52,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/icons/$icon.svg',
                    width: 21,
                    height: 21,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: color,
                      height: 1.2,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      button: true,
      label: l10n.tabCreateHint,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 76,
          child: Column(
            children: [
              Hexagon(
                width: 62,
                height: 68,
                color: AppColors.paper,
                child: Hexagon(
                  width: 52,
                  height: 58,
                  gradient: const LinearGradient(
                    // CSS: linear-gradient(160deg, #17787A 0%, #00384D 70%).
                    begin: Alignment(-0.34, -1),
                    end: Alignment(0.34, 1),
                    colors: [Color(0xFF17787A), AppColors.petrol],
                    stops: [0, 0.7],
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/plus.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      AppColors.paper,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -3),
                child: Text(
                  l10n.tabCreate,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppColors.petrol,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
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
