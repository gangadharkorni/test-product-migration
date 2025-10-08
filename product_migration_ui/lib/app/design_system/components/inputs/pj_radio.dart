import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJRadio extends StatelessWidget {
  const PJRadio({required this.isSelected, required this.onPressed, super.key, this.enabled = true});

  final VoidCallback onPressed;
  final bool isSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: enabled ? onPressed : null,
    isSelected: isSelected,
    hoverColor: context.pjColors.black300,
    disabledColor: context.pjColors.black300,
    splashColor: context.pjColors.papaGreenBase,
    padding: EdgeInsets.zero,
    icon: Container(
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        color: enabled ? null : context.pjColors.black300,
        borderRadius: BorderRadius.all(PJRadius.xl.value),
        border: Border.all(
          width: isSelected ? PJBorderWidth.l.value : PJBorderWidth.s.value,
          color: isSelected ? context.pjColors.papaGreenBase : context.pjColors.black500,
        ),
      ),
    ),
  );
}
