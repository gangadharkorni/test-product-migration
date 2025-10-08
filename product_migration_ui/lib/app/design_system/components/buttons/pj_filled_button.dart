import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJFilledButton extends StatelessWidget {
  const PJFilledButton({
    required Widget child,
    required PJButtonHeight height,
    required PJTextStyle textStyle,
    required VoidCallback? onPressed,
    required PJFilledButtonBackgroundColor backgroundColor,
    VoidCallback? onPressedWhenDisabled,
    super.key,
  }) : _child = child,
       _height = height,
       _textStyle = textStyle,
       _backgroundColor = backgroundColor,
       _onPressed = onPressed,
       _onPressedWhenDisabled = onPressedWhenDisabled;

  factory PJFilledButton.small(
    String text, {
    required VoidCallback? onPressed,
    VoidCallback? onPressedWhenDisabled,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledButton(
    key: key,
    height: PJButtonHeight.small,
    textStyle: PJTextStyle.sarabunBodyCopyLarge(fontWeight: PJSarabunFontWeight.bold),
    backgroundColor: backgroundColor,
    onPressed: onPressed,
    onPressedWhenDisabled: onPressedWhenDisabled,
    child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
  );

  factory PJFilledButton.medium(
    String text, {
    required VoidCallback? onPressed,
    VoidCallback? onPressedWhenDisabled,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledButton(
    key: key,
    height: PJButtonHeight.medium,
    textStyle: PJTextStyle.sarabunBodyCopyLarge(fontWeight: PJSarabunFontWeight.bold),
    backgroundColor: backgroundColor,
    onPressed: onPressed,
    onPressedWhenDisabled: onPressedWhenDisabled,
    child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
  );

  factory PJFilledButton.large(
    String text, {
    required VoidCallback? onPressed,
    VoidCallback? onPressedWhenDisabled,
    PJFilledButtonBackgroundColor backgroundColor = PJFilledButtonBackgroundColor.papaGreenBase,
    Key? key,
  }) => PJFilledButton(
    key: key,
    height: PJButtonHeight.large,
    textStyle: PJTextStyle.sarabunBodyCopyLarge(fontWeight: PJSarabunFontWeight.bold),
    backgroundColor: backgroundColor,
    onPressed: onPressed,
    onPressedWhenDisabled: onPressedWhenDisabled,
    child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
  );

  final Widget _child;
  final PJButtonHeight _height;
  final PJTextStyle _textStyle;
  final VoidCallback? _onPressed;
  final VoidCallback? _onPressedWhenDisabled;
  final PJFilledButtonBackgroundColor _backgroundColor;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _height.value, minWidth: 140),
    child: Listener(
      onPointerDown: (event) {
        if (_onPressed == null && _onPressedWhenDisabled != null) {
          _onPressedWhenDisabled();
        }
      },
      child: FilledButton(
        onPressed: _onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: _getBackgroundColor(context),
          foregroundColor: _getTextColor(context),
          disabledBackgroundColor: context.pjColors.black300,
          disabledForegroundColor: context.pjColors.black700,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.xl.value)),
          alignment: Alignment.center,
          textStyle: _textStyle,
        ),
        child: _child,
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
}
