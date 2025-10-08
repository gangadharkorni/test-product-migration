import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJAddButton extends StatelessWidget {
  const PJAddButton({
    required PJAddButtonDimensions buttonDimensions,
    required VoidCallback? onPressed,
    required PJAddButtonBackgroundColor backgroundColor,
    required PJAddButtonIconColor iconColor,
    required PJAddButtonBorderColor borderColor,
    super.key,
  }) : _buttonDimensions = buttonDimensions,
       _onPressed = onPressed,
       _backgroundColor = backgroundColor,
       _iconColor = iconColor,
       _borderColor = borderColor;

  factory PJAddButton.pepperoncini({required VoidCallback? onPressed, required PJAddButtonDimensions buttonDimensions, Key? key}) =>
      PJAddButton(
        key: key,
        buttonDimensions: buttonDimensions,
        backgroundColor: PJAddButtonBackgroundColor.pepperonciniGreenBase,
        onPressed: onPressed,
        iconColor: PJAddButtonIconColor.papaGreenBase,
        borderColor: PJAddButtonBorderColor.papaGreenBase,
      );

  factory PJAddButton.papaGreen({required VoidCallback? onPressed, required PJAddButtonDimensions buttonDimensions, Key? key}) =>
      PJAddButton(
        key: key,
        buttonDimensions: buttonDimensions,
        backgroundColor: PJAddButtonBackgroundColor.papaGreenBase,
        onPressed: onPressed,
        iconColor: PJAddButtonIconColor.black50,
        borderColor: PJAddButtonBorderColor.papaGreenBase,
      );

  factory PJAddButton.papaGreenWithDoughie({required VoidCallback? onPressed, required PJAddButtonDimensions buttonDimensions, Key? key}) =>
      PJAddButton(
        key: key,
        buttonDimensions: buttonDimensions,
        backgroundColor: PJAddButtonBackgroundColor.papaGreenBase,
        onPressed: onPressed,
        iconColor: PJAddButtonIconColor.black50,
        borderColor: PJAddButtonBorderColor.doughieBase,
      );

  final PJAddButtonDimensions _buttonDimensions;
  final VoidCallback? _onPressed;
  final PJAddButtonBackgroundColor _backgroundColor;
  final PJAddButtonIconColor _iconColor;
  final PJAddButtonBorderColor _borderColor;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: _buttonDimensions.height),
    child: ElevatedButton(
      onPressed: _onPressed,
      style: ElevatedButton.styleFrom(
        shape: CircleBorder(
          side: BorderSide(color: _getBorderColor(context), width: _buttonDimensions.borderWidth),
        ),
        backgroundColor: _getBackgroundColor(context),
        disabledBackgroundColor: context.pjColors.black300,
        elevation: 0,
      ),
      child: PJIcon(PJAssetIcon.pjPlus, color: _getIconColor(context), iconSize: _getIconSize()),
    ),
  );

  bool get enabled => _onPressed != null;

  Color _getBackgroundColor(BuildContext context) {
    switch (_backgroundColor) {
      case PJAddButtonBackgroundColor.pepperonciniGreenBase:
        return context.pjColors.pepperonciniGreenBase;
      case PJAddButtonBackgroundColor.papaGreenBase:
        return context.pjColors.papaGreenBase;
    }
  }

  Color _getIconColor(BuildContext context) {
    if (enabled) {
      switch (_iconColor) {
        case PJAddButtonIconColor.papaGreenBase:
          return context.pjColors.papaGreenBase;
        case PJAddButtonIconColor.black50:
          return context.pjColors.black50;
      }
    }
    return context.pjColors.black50;
  }

  Color _getBorderColor(BuildContext context) {
    if (enabled) {
      switch (_borderColor) {
        case PJAddButtonBorderColor.papaGreenBase:
          return context.pjColors.papaGreenBase;
        case PJAddButtonBorderColor.doughieBase:
          return context.pjColors.doughieBase;
      }
    }
    return context.pjColors.black300;
  }

  PJIconSize _getIconSize() {
    switch (_buttonDimensions) {
      case PJAddButtonDimensions.small:
        return PJIconSize.s;
      case PJAddButtonDimensions.large:
        return PJIconSize.xl;
    }
  }
}

enum PJAddButtonDimensions {
  small(28, 2.5),
  large(50, 4);

  const PJAddButtonDimensions(this.height, this.borderWidth);
  final double height;
  final double borderWidth;
}

enum PJAddButtonBackgroundColor { pepperonciniGreenBase, papaGreenBase }

enum PJAddButtonIconColor { papaGreenBase, black50 }

enum PJAddButtonBorderColor { papaGreenBase, doughieBase }
