import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTextButton extends StatelessWidget {
  const PJTextButton._({required String text, required PJButtonHeight height, required VoidCallback? onPressed, super.key})
    : _text = text,
      _height = height,
      _onPressed = onPressed;

  factory PJTextButton.small(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJTextButton._(key: key, text: text, height: PJButtonHeight.small, onPressed: onPressed);

  factory PJTextButton.medium(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJTextButton._(key: key, text: text, height: PJButtonHeight.medium, onPressed: onPressed);

  factory PJTextButton.large(String text, {required VoidCallback? onPressed, Key? key}) =>
      PJTextButton._(key: key, text: text, height: PJButtonHeight.large, onPressed: onPressed);

  final String _text;
  final PJButtonHeight _height;
  final VoidCallback? _onPressed;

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
      child: Text(_text),
    ),
  );
}
