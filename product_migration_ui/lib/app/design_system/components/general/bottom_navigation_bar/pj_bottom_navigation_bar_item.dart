import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/general/bottom_navigation_bar/pj_bottom_navigation_bar_icon.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class PJBottomNavigationBarItem extends BottomBarItem {
  PJBottomNavigationBarItem({
    required String label,
    required PJAssetIcon selectedIcon,
    required PJAssetIcon unselectedIcon,
    int cartQuantity = 0,
  }) : super(
         selectedIcon: PJBottomNavigationBarIcon(label: label, icon: selectedIcon, isSelected: true, cartQuantity: cartQuantity),
         icon: PJBottomNavigationBarIcon(label: label, icon: unselectedIcon, isSelected: false, cartQuantity: cartQuantity),
         title: const SizedBox.shrink(),
       );
}
