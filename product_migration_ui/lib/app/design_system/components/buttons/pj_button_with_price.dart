import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/general/pj_vertical_divider.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJButtonWithPrice extends StatelessWidget {
  const PJButtonWithPrice(this.text, {required this.price, required this.onPressed, this.onPressedWhenDisabled, super.key});

  final String text;
  final String price;
  final VoidCallback? onPressed;
  final VoidCallback? onPressedWhenDisabled;

  @override
  Widget build(BuildContext context) => PJFilledButton(
    onPressed: onPressed,
    onPressedWhenDisabled: onPressedWhenDisabled,
    height: PJButtonHeight.medium,
    textStyle: PJTextStyle.sarabunBodyCopyDefault(fontWeight: PJSarabunFontWeight.bold),
    backgroundColor: PJFilledButtonBackgroundColor.papaGreenBase,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Text(text, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        if (price.isNotEmpty) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
                child: SizedBox(
                  height: PJUiConstants.buttonWithPriceDividerHeight,
                  child: PJVerticalDivider(color: onPressed != null ? context.pjColors.black100 : context.pjColors.black700),
                ),
              ),
              PJSarabunText.bodyCopyDefault(price, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ],
    ),
  );
}
