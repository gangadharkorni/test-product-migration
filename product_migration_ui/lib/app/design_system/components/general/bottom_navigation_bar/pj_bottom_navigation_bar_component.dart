import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/general/bottom_navigation_bar/pj_bottom_navigation_bar_item.dart';
import 'package:papa_johns/app/design_system/tokens/pj_padding_value.dart';
import 'package:papa_johns/l10n/l10n.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class PJBottomNavigationBarComponent extends StatelessWidget {
  const PJBottomNavigationBarComponent({
    required this.currentIndex,
    required this.onTap,
    required this.cartQuantity,
    this.includeCartTab = true,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;
  final int cartQuantity;
  final bool includeCartTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StylishBottomBar(
      option: AnimatedBarOptions(
        padding: EdgeInsets.only(top: PJPaddingValue.xxs.value, bottom: PJPaddingValue.xxxs.value),
      ),
      backgroundColor: Colors.transparent,
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        PJBottomNavigationBarItem(
          selectedIcon: PJAssetIcon.bottomtabHomeSelected,
          unselectedIcon: PJAssetIcon.bottomtabHomeUnselected,
          label: l10n.home,
        ),
        PJBottomNavigationBarItem(
          selectedIcon: PJAssetIcon.bottomtabMenuSelected,
          unselectedIcon: PJAssetIcon.bottomtabMenuUnselected,
          label: l10n.menu,
        ),
        PJBottomNavigationBarItem(
          selectedIcon: PJAssetIcon.bottomtabDealsSelected,
          unselectedIcon: PJAssetIcon.bottomtabDealsUnselected,
          label: l10n.deals,
        ),
        PJBottomNavigationBarItem(
          selectedIcon: PJAssetIcon.bottomtabRewardsSelected,
          unselectedIcon: PJAssetIcon.bottomtabRewardsUnselected,
          label: l10n.rewards,
        ),
        PJBottomNavigationBarItem(
          selectedIcon: PJAssetIcon.bottomtabProfileSelected,
          unselectedIcon: PJAssetIcon.bottomtabProfileUnselected,
          label: l10n.profile,
        ),
        if (includeCartTab)
          PJBottomNavigationBarItem(
            selectedIcon: PJAssetIcon.bottomtabCartSelected,
            unselectedIcon: PJAssetIcon.bottomtabCartUnselected,
            label: l10n.cart,
            cartQuantity: cartQuantity,
          ),
      ],
    );
  }
}
