import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJBottomNavigationBarIcon extends StatelessWidget {
  const PJBottomNavigationBarIcon({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.cartQuantity,
    super.key,
  });

  final String label;
  final PJAssetIcon icon;
  final bool isSelected;
  final int cartQuantity;

  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
    child: Container(
      height: 57,
      width: 57,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(PJRadius.xxs.value),
        color: isSelected ? context.pjColors.green50 : Colors.transparent,
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.topRight,
          clipBehavior: Clip.none,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PJIcon(icon, color: isSelected ? context.pjColors.papaGreenBase : context.pjColors.black700, iconSize: PJIconSize.xl),
                PJSarabunText.legalese(
                  label,
                  color: isSelected ? context.pjColors.papaGreenBase : context.pjColors.black700,
                  fontWeight: isSelected ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
                ),
              ],
            ),
            if (cartQuantity > 0)
              Positioned(
                left: PJPaddingValue.s.value,
                bottom: PJPaddingValue.l.value,
                child: PJCartQuantityBadge(quantity: cartQuantity),
              ),
          ],
        ),
      ),
    ),
  );
}
