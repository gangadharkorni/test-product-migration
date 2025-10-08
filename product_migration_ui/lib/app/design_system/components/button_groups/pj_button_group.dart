import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/components.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/themes/themes.dart';
import 'package:papa_johns/app/design_system/tokens/tokens.dart';

class PJButtonGroup<T> extends StatelessWidget {
  const PJButtonGroup({
    required this.options,
    required this.onOptionSelected,
    required this.isOptionSelected,
    required this.itemAsString,
    super.key,
  });

  final List<T> options;
  final ValueChanged<T> onOptionSelected;
  final bool Function(T item) isOptionSelected;
  final String Function(T item) itemAsString;

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(PJRadius.xl.value),
      border: Border.all(color: context.pjColors.black300),
    ),
    child: IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final option in options)
            if (isOptionSelected(option)) ...[
              Expanded(
                child: PJFilledButton(
                  height: PJButtonHeight.medium,
                  textStyle: PJTextStyle.sarabunBodyCopyDefault(fontWeight: PJSarabunFontWeight.bold),
                  onPressed: () {
                    onOptionSelected(option);
                  },
                  backgroundColor: PJFilledButtonBackgroundColor.papaGreenBase,
                  child: Text(itemAsString(option)),
                ),
              ),
            ] else ...[
              Expanded(
                child: PJLink.medium(
                  itemAsString(option),
                  onPressed: () {
                    onOptionSelected(option);
                  },
                  color: PJLinkColor.black,
                  decoration: PJLinkTextDecoration.normal,
                ),
              ),
            ],
        ],
      ),
    ),
  );
}
