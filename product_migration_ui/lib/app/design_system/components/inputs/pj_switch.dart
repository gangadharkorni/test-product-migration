import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';

class PJSwitch extends StatelessWidget {
  const PJSwitch({required this.isSelected, required this.onChanged, super.key});

  final bool isSelected;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final enabledThumbColor = WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.selected: context.pjColors.papaGreenBase,
      WidgetState.any: context.pjColors.black50,
    });

    final disabledThumbColor = WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.any: context.pjColors.black400,
    });

    return Theme(
      data: ThemeData(useMaterial3: false),
      child: Switch(
        value: isSelected,
        onChanged: onChanged,
        activeTrackColor: enabled ? context.pjColors.papaGreen800 : context.pjColors.black300,
        inactiveTrackColor: context.pjColors.black300,
        thumbColor: enabled ? enabledThumbColor : disabledThumbColor,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  bool get enabled => onChanged != null;
}
