import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_font.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_size.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';

class PJOutlineText extends StatelessWidget {
  const PJOutlineText(this.value, {super.key});

  final String value;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Text(
        value,
        style: TextStyle(
          height: PJTextSize.h3.lineHeight,
          fontFamily: PJFont.pappy.fontFamily,
          fontSize: PJTextSize.h3.size,
          fontWeight: FontWeight.w400,
          foreground: Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..color = Colors.white,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          height: PJTextSize.h3.lineHeight,
          fontFamily: PJFont.pappy.fontFamily,
          fontSize: PJTextSize.h3.size,
          fontWeight: FontWeight.w400,
          color: context.pjColors.redBase,
        ),
      ),
    ],
  );
}
