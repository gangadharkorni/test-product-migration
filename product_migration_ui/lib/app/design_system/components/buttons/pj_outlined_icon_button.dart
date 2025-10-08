import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJOutlinedIconButton extends StatelessWidget {
  const PJOutlinedIconButton._({
    required String text,
    required PJButtonHeight height,
    required AsyncCallback? onPressed,
    required PJAssetIcon icon,
    super.key,
  }) : _text = text,
       _height = height,
       _onPressed = onPressed,
       _icon = icon;

  factory PJOutlinedIconButton.small(String text, {required AsyncCallback? onPressed, required PJAssetIcon icon, Key? key}) =>
      PJOutlinedIconButton._(key: key, text: text, height: PJButtonHeight.small, onPressed: onPressed, icon: icon);

  factory PJOutlinedIconButton.medium(String text, {required AsyncCallback? onPressed, required PJAssetIcon icon, Key? key}) =>
      PJOutlinedIconButton._(key: key, text: text, height: PJButtonHeight.medium, onPressed: onPressed, icon: icon);

  factory PJOutlinedIconButton.large(String text, {required AsyncCallback? onPressed, required PJAssetIcon icon, Key? key}) =>
      PJOutlinedIconButton._(key: key, text: text, height: PJButtonHeight.large, onPressed: onPressed, icon: icon);

  final String _text;
  final PJAssetIcon _icon;
  final PJButtonHeight _height;
  final AsyncCallback? _onPressed;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value),
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: _onPressed == null ? context.pjColors.black300 : context.pjColors.papaGreenBase,
          width: PJBorderWidth.s.value,
        ),
        disabledBackgroundColor: context.pjColors.black100,
        disabledForegroundColor: context.pjColors.black300,
        backgroundColor: context.pjColors.black100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.xl.value)),
        textStyle: TextStyle(
          fontSize: PJTextSize.bodyCopyLarge.size,
          fontFamily: PJFont.sarabun.fontFamily,
          fontWeight: PJSarabunFontWeight.bold.weight,
          height: 1,
        ),
      ),
      onPressed: _onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PJIcon(
            _icon,
            iconSize: PJIconSize.m,
            color: _onPressed == null ? context.pjColors.black300 : context.pjColors.papaGreenBase,
            fit: BoxFit.scaleDown,
          ),
          PJGap.xs(),
          Text(
            _text,
            style: TextStyle(
              fontSize: PJTextSize.bodyCopyLarge.size,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.bold.weight,
              color: _onPressed == null ? context.pjColors.black300 : context.pjColors.papaGreenBase,
            ),
          ),
        ],
      ),
    ),
  );
}
