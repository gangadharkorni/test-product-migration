import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_number_input/pj_number_input.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJNumberInputCollapsed extends StatelessWidget {
  const PJNumberInputCollapsed({
    required this.quantity,
    required this.quantityText,
    required this.enabled,
    this.colorVariation = PJNumberInputColor.papaGreen,
    super.key,
  });

  final int quantity;
  final String quantityText;
  final bool enabled;
  final PJNumberInputColor colorVariation;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: enabled
          ? switch (colorVariation) {
              PJNumberInputColor.papaGreen => context.pjColors.papaGreenBase,
              PJNumberInputColor.white => Colors.white,
            }
          : context.pjColors.black300,
      shape: BoxShape.circle,
      border: Border.all(color: context.pjColors.black300),
    ),
    child: Padding(
      padding: EdgeInsets.all(PJPaddingValue.xs.value),
      child: PJSarabunText.bodyCopySmall(
        quantity.toString() + quantityText,
        fontWeight: PJSarabunFontWeight.bold,
        color: switch (colorVariation) {
          PJNumberInputColor.papaGreen => context.pjColors.black50,
          PJNumberInputColor.white => context.pjColors.black500,
        },
      ),
    ),
  );
}
