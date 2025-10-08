import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJOutlinedButton extends StatelessWidget {
  const PJOutlinedButton._({required String text, required PJButtonHeight height, required VoidCallback? onPressed, super.key})
    : _text = text,
      _height = height,
      _onPressed = onPressed;

  factory PJOutlinedButton.small(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJOutlinedButton._(key: key, text: text, height: PJButtonHeight.small, onPressed: onPressed);

  factory PJOutlinedButton.medium(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJOutlinedButton._(key: key, text: text, height: PJButtonHeight.medium, onPressed: onPressed);

  factory PJOutlinedButton.large(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJOutlinedButton._(key: key, text: text, height: PJButtonHeight.large, onPressed: onPressed);

  final String _text;
  final PJButtonHeight _height;
  final VoidCallback? _onPressed;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value, minWidth: 140),
    child: FilledButton(
      onPressed: _onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: _onPressed == null ? context.pjColors.black300 : context.pjColors.papaGreenBase,
          width: PJBorderWidth.xs.value,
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
      child: Text(
        _text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: PJTextSize.bodyCopyLarge.size,
          fontFamily: PJFont.sarabun.fontFamily,
          fontWeight: PJSarabunFontWeight.bold.weight,
          color: _onPressed != null ? context.pjColors.papaGreenBase : context.pjColors.black300,
        ),
      ),
    ),
  );
}
