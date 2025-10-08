import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';

class PJCheckBox extends StatelessWidget {
  const PJCheckBox({required this.value, required this.onChanged, super.key});

  final bool? value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) => Transform.scale(
    scale: 1.2,
    child: Checkbox(
      value: value,
      onChanged: onChanged,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return context.pjColors.black300;
        }
        return null;
      }),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      side: BorderSide(color: onChanged == null ? context.pjColors.black300 : context.pjColors.black500),
      tristate: true,
    ),
  );
}
