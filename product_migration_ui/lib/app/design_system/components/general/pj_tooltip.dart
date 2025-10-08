import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJInfoTooltip extends StatelessWidget {
  const PJInfoTooltip({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: message,
    triggerMode: TooltipTriggerMode.tap,
    margin: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
    verticalOffset: PJPaddingValue.s.value,
    showDuration: const Duration(seconds: 5),
    textStyle: TextStyle(
      color: context.pjColors.black100,
      fontFamily: PJFont.sarabun.fontFamily,
      fontWeight: PJSarabunFontWeight.regular.weight,
    ),
    child: Padding(
      padding: EdgeInsets.all(PJPaddingValue.xxs.value),
      child: PJIcon(PJAssetIcon.iconInfo, iconSize: PJIconSize.s, color: context.pjColors.black900),
    ),
  );
}
