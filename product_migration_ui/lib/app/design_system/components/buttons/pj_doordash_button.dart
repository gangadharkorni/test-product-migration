import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDoordashButton extends StatelessWidget {
  const PJDoordashButton(String text, {required VoidCallback? onPressed, PJButtonHeight height = PJButtonHeight.large, super.key})
    : _text = text,
      _onPressed = onPressed,
      _height = height;

  final String _text;
  final VoidCallback? _onPressed;
  final PJButtonHeight _height;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value),
    child: FilledButton(
      onPressed: _onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFEF3C25),
        disabledBackgroundColor: context.pjColors.black300,
        disabledForegroundColor: context.pjColors.black100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.xl.value)),
        textStyle: TextStyle(
          fontSize: PJTextSize.bodyCopyDefault.size,
          fontFamily: PJFont.sarabun.fontFamily,
          fontWeight: PJSarabunFontWeight.bold.weight,
          height: 1,
          color: Colors.white,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const PJIcon(PJAssetIcon.doordash, iconSize: PJIconSize.m),
          PJGap.xs(),
          Flexible(child: Text(_text)),
        ],
      ),
    ),
  );
}
