import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJStepItemListTile extends StatelessWidget {
  const PJStepItemListTile({required this.step, required this.enabled, this.title, this.optionalLabel, this.onPressed, super.key});

  final int step;
  final String? title;
  final bool enabled;
  final String? optionalLabel;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: enabled ? onPressed : null,
    child: Container(
      constraints: const BoxConstraints(minHeight: 70),
      padding: EdgeInsets.fromLTRB(PJPaddingValue.xs.value, PJPaddingValue.xxs.value, 0, PJPaddingValue.xxs.value),
      decoration: BoxDecoration(
        border: Border.all(color: enabled ? context.pjColors.papaGreenBase : context.pjColors.black300, width: enabled ? 2 : 1),
        borderRadius: BorderRadius.all(PJRadius.xs.value),
      ),
      child: Row(
        children: [
          Container(
            height: enabled ? 40 : 32,
            width: enabled ? 40 : 32,
            decoration: BoxDecoration(
              color: enabled ? context.pjColors.papaGreenBase : context.pjColors.black300,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Center(
              child: PJSarabunText.bodyCopyLarge(
                '$step',
                color: enabled ? context.pjColors.black50 : context.pjColors.black400,
                fontWeight: PJSarabunFontWeight.bold,
              ),
            ),
          ),
          PJGap.xxs(),
          Expanded(
            child: Row(
              children: [
                if (title case final title?) ...[
                  Flexible(
                    child: PJSarabunText.bodyCopyLarge(
                      title,
                      color: enabled ? context.pjColors.papaGreenBase : null,
                      fontWeight: enabled ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                if (optionalLabel != null) ...[PJGap.xxs(), PJSarabunText.caption('($optionalLabel)')],
              ],
            ),
          ),
          PJAddButton.papaGreen(onPressed: enabled ? onPressed : null, buttonDimensions: PJAddButtonDimensions.small),
        ],
      ),
    ),
  );
}
