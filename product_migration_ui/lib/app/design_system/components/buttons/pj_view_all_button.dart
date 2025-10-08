import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJViewAllButton extends StatelessWidget {
  const PJViewAllButton({required this.viewAllText, super.key, this.viewAllOnPressed});

  final String viewAllText;
  final VoidCallback? viewAllOnPressed;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.transparent,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: context.pjColors.papaGreenBase, elevation: 0, shape: const CircleBorder()),
          onPressed: viewAllOnPressed,
          child: PJIcon(PJAssetIcon.chevronRight, color: context.pjColors.black50, iconSize: PJIconSize.xl),
        ),
        PJGap.xs(),
        PJSarabunText.bodyCopyDefault(viewAllText),
      ],
    ),
  );
}
