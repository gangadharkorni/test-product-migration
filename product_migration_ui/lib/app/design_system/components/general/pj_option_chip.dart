import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJOptionChip extends StatelessWidget {
  const PJOptionChip({required this.label, required this.icon, required this.isSelected, required this.onTap, super.key});

  final String label;
  final PJAssetIcon icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value, vertical: PJPaddingValue.xxxs.value),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(PJGapValue.xl.value),
        border: BoxBorder.all(color: isSelected ? context.pjColors.papaGreenBase : context.pjColors.black300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PJIcon(icon, iconSize: PJIconSize.l, color: context.pjColors.papaGreenBase),
          PJGap.xxs(),
          PJSarabunText.bodyCopyDefault(label),
        ],
      ),
    ),
  );
}
