import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTextIconButton extends StatelessWidget {
  const PJTextIconButton._({
    required String text,
    required PJButtonHeight height,
    required VoidCallback? onPressed,
    super.key,
    PJAssetIcon? icon,
  }) : _text = text,
       _height = height,
       _icon = icon,
       _onPressed = onPressed;

  factory PJTextIconButton.small(String text, {required VoidCallback? onPressed, Key? key, PJAssetIcon? icon}) =>
      PJTextIconButton._(key: key, text: text, height: PJButtonHeight.small, onPressed: onPressed, icon: icon);

  factory PJTextIconButton.medium(String text, {required VoidCallback? onPressed, Key? key, PJAssetIcon? icon}) =>
      PJTextIconButton._(key: key, text: text, height: PJButtonHeight.medium, onPressed: onPressed, icon: icon);

  factory PJTextIconButton.large(String text, {required VoidCallback? onPressed, Key? key, PJAssetIcon? icon}) =>
      PJTextIconButton._(key: key, text: text, height: PJButtonHeight.large, onPressed: onPressed, icon: icon);

  final String _text;
  final PJButtonHeight _height;
  final VoidCallback? _onPressed;
  final PJAssetIcon? _icon;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value),
    child: TextButton(
      onPressed: _onPressed,
      style: TextButton.styleFrom(
        textStyle: TextStyle(
          fontSize: PJTextSize.bodyCopyDefault.size,
          fontFamily: PJFont.sarabun.fontFamily,
          fontWeight: PJSarabunFontWeight.bold.weight,
          color: context.pjColors.papaGreenBase,
          height: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_icon != null) ...[PJIcon(_icon, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.s), PJGap.xs()],
          Text(_text),
        ],
      ),
    ),
  );
}
