import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJFilledIconButton extends StatelessWidget {
  const PJFilledIconButton._({
    required String text,
    required PJButtonHeight height,
    required VoidCallback? onPressed,
    required PJFilledButtonBackgroundColor backgroundColor,
    required PJAssetIcon icon,
    super.key,
  }) : _text = text,
       _height = height,
       _onPressed = onPressed,
       _backgroundColor = backgroundColor,
       _icon = icon;

  factory PJFilledIconButton.small(
    String text, {
    required VoidCallback? onPressed,
    required PJAssetIcon icon,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledIconButton._(
    key: key,
    text: text,
    height: PJButtonHeight.small,
    onPressed: onPressed,
    backgroundColor: backgroundColor,
    icon: icon,
  );

  factory PJFilledIconButton.medium(
    String text, {
    required VoidCallback? onPressed,
    required PJAssetIcon icon,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledIconButton._(
    key: key,
    text: text,
    height: PJButtonHeight.medium,
    onPressed: onPressed,
    backgroundColor: backgroundColor,
    icon: icon,
  );

  factory PJFilledIconButton.large(
    String text, {
    required VoidCallback? onPressed,
    required PJAssetIcon icon,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledIconButton._(
    key: key,
    text: text,
    height: PJButtonHeight.large,
    onPressed: onPressed,
    backgroundColor: backgroundColor,
    icon: icon,
  );

  final String _text;
  final PJAssetIcon _icon;
  final PJButtonHeight _height;
  final VoidCallback? _onPressed;
  final PJFilledButtonBackgroundColor _backgroundColor;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value),
    child: FilledButton(
      onPressed: _onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: _getBackgroundColor(context),
        disabledBackgroundColor: context.pjColors.black300,
        disabledForegroundColor: context.pjColors.black100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.xl.value)),
        textStyle: TextStyle(
          fontSize: PJTextSize.bodyCopyDefault.size,
          fontFamily: PJFont.sarabun.fontFamily,
          fontWeight: PJSarabunFontWeight.bold.weight,
          height: 1,
          color: _getTextColor(context),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          PJIcon(_icon, color: _getIconColor(context), iconSize: PJIconSize.l),
          PJGap.xs(),
          Text(_text),
        ],
      ),
    ),
  );

  Color _getBackgroundColor(BuildContext context) {
    switch (_backgroundColor) {
      case PJFilledButtonBackgroundColor.pepperonciniGreenBase:
        return context.pjColors.pepperonciniGreenBase;
      case PJFilledButtonBackgroundColor.papaGreenBase:
        return context.pjColors.papaGreenBase;
    }
  }

  Color _getTextColor(BuildContext context) {
    switch (_backgroundColor) {
      case PJFilledButtonBackgroundColor.pepperonciniGreenBase:
        return context.pjColors.papaGreenBase;
      case PJFilledButtonBackgroundColor.papaGreenBase:
        return context.pjColors.black50;
    }
  }

  Color _getIconColor(BuildContext context) {
    switch (_backgroundColor) {
      case PJFilledButtonBackgroundColor.pepperonciniGreenBase:
        return context.pjColors.papaGreenBase;
      case PJFilledButtonBackgroundColor.papaGreenBase:
        return context.pjColors.black50;
    }
  }
}
