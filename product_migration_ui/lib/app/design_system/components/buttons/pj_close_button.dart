import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJCloseButton extends StatelessWidget {
  const PJCloseButton({this.onTap, super.key});

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.pjColors.black50,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: context.pjColors.black900.withAlpha(100), offset: const Offset(0, 2), blurRadius: 2)],
      ),
      child: Padding(
        padding: EdgeInsets.all(PJPaddingValue.xxxs.value),
        child: const PJIcon(PJAssetIcon.close, iconSize: PJIconSize.m),
      ),
    ),
  );
}
