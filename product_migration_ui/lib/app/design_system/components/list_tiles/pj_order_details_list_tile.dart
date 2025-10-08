import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJOrderDetailsListTile extends StatelessWidget {
  const PJOrderDetailsListTile({
    required this.icon,
    required this.mainText,
    required this.currentSelectionText,
    required this.onTap,
    this.showDivider = true,
    super.key,
  });

  final PJAssetIcon icon;
  final String mainText;
  final String? currentSelectionText;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      PJGap.s(),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PJIcon(icon, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
          PJGap.xs(),
          Flexible(
            fit: FlexFit.tight,
            child: PJSarabunText.bodyCopyLarge(mainText, color: context.pjColors.black900, maxLines: 2, overflow: TextOverflow.ellipsis),
          ),
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                if (currentSelectionText case final currentSelectionText?)
                  DecoratedBox(
                    decoration: BoxDecoration(color: context.pjColors.papaGreenBase, borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        PJPaddingValue.xxs.value,
                        PJPaddingValue.xxxs.value,
                        PJPaddingValue.xxs.value,
                        PJPaddingValue.xxxs.value,
                      ),
                      child: PJSarabunText.bodyCopySmall(
                        currentSelectionText,
                        fontWeight: PJSarabunFontWeight.bold,
                        color: context.pjColors.black50,
                      ),
                    ),
                  ),
                PJIcon(PJAssetIcon.chevronRight, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xxl),
              ],
            ),
          ),
        ],
      ),
      PJGap.s(),
      if (showDivider) Divider(height: 1, color: context.pjColors.papaGreenBase),
    ],
  );
}
