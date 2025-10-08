import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

enum PJAccordionButtonColor { blue, black }

class PJAccordionButton extends StatelessWidget {
  const PJAccordionButton(
    this.text, {
    required this.isExpanded,
    required this.onPressed,
    this.color = PJAccordionButtonColor.blue,
    super.key,
  });

  final String text;
  final PJAccordionButtonColor color;
  final bool isExpanded;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onPressed,
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      overlayColor: Colors.transparent,
      foregroundColor: switch (color) {
        PJAccordionButtonColor.blue => context.pjColors.blueBase,
        PJAccordionButtonColor.black => context.pjColors.black900,
      },
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PJSarabunText.bodyCopyDefault(text, fontWeight: isExpanded ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular),
        PJIcon(
          isExpanded ? PJAssetIcon.chevronUp : PJAssetIcon.chevronDown,
          iconSize: PJIconSize.m,
          color: switch (color) {
            PJAccordionButtonColor.blue => context.pjColors.blueBase,
            PJAccordionButtonColor.black => context.pjColors.black900,
          },
        ),
      ],
    ),
  );
}
