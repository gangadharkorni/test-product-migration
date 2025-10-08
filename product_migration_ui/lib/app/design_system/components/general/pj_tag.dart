import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

enum PJTagColor {
  red,
  gray,
  greenBase,
  pepperonciniGreenBase;

  Color getColor(BuildContext context) => switch (this) {
    PJTagColor.red => context.pjColors.redBase,
    PJTagColor.gray => context.pjColors.black500,
    PJTagColor.greenBase => context.pjColors.papaGreenBase,
    PJTagColor.pepperonciniGreenBase => context.pjColors.pepperonciniGreenBase,
  };
}

class PJTag extends StatelessWidget {
  const PJTag(this.text, {required this.color, super.key});

  final String text;
  final PJTagColor color;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxxs.value),
    decoration: BoxDecoration(color: color.getColor(context), borderRadius: BorderRadius.all(PJRadius.xxxxs.value)),
    child: PJPappaSansText.bodyCopyDefault(
      text.toUpperCase(),
      color: color == PJTagColor.pepperonciniGreenBase ? context.pjColors.black900 : context.pjColors.black50,
      fontWeight: FontWeight.w500,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );
}
