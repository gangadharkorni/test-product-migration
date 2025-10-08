import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_font.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_sarabun_text.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_size.dart';
import 'package:papa_johns/app/design_system/themes/themes.dart';

enum PJLinkColor { black, blue, red }

enum PJLinkTextDecoration { normal, underline }

class PJLink extends StatelessWidget {
  const PJLink._({
    required this.text,
    required this.textSize,
    required this.color,
    required this.onPressed,
    required this.decoration,
    required this.alignment,
    super.key,
  });

  factory PJLink.small(
    String text, {
    required VoidCallback? onPressed,
    required PJLinkColor color,
    required PJLinkTextDecoration decoration,
    Alignment? alignment,
    Key? key,
  }) => PJLink._(
    key: key,
    text: text,
    textSize: PJTextSize.bodyCopySmall,
    color: color,
    decoration: decoration,
    onPressed: onPressed,
    alignment: alignment,
  );

  factory PJLink.medium(
    String text, {
    required VoidCallback? onPressed,
    required PJLinkColor color,
    required PJLinkTextDecoration decoration,
    Alignment? alignment,
    Key? key,
  }) => PJLink._(
    key: key,
    text: text,
    textSize: PJTextSize.bodyCopyDefault,
    color: color,
    decoration: decoration,
    onPressed: onPressed,
    alignment: alignment,
  );

  factory PJLink.large(
    String text, {
    required VoidCallback? onPressed,
    required PJLinkColor color,
    required PJLinkTextDecoration decoration,
    Alignment? alignment,
    Key? key,
  }) => PJLink._(
    key: key,
    text: text,
    textSize: PJTextSize.bodyCopyLarge,
    color: color,
    decoration: decoration,
    onPressed: onPressed,
    alignment: alignment,
  );

  final String text;
  final PJTextSize textSize;
  final PJLinkColor color;
  final PJLinkTextDecoration decoration;
  final Alignment? alignment;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => TextButton(
    style: TextButton.styleFrom(
      alignment: alignment,
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      overlayColor: Colors.transparent,
      foregroundColor: switch (color) {
        PJLinkColor.black => context.pjColors.black900,
        PJLinkColor.blue => context.pjColors.blueBase,
        PJLinkColor.red => context.pjColors.redBase,
      },
      textStyle: TextStyle(
        fontSize: textSize.size,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: PJSarabunFontWeight.regular.weight,
        color: switch (color) {
          PJLinkColor.black => context.pjColors.black900,
          PJLinkColor.blue => context.pjColors.blueBase,
          PJLinkColor.red => context.pjColors.redBase,
        },
        height: textSize.lineHeight,
        decoration: switch (decoration) {
          PJLinkTextDecoration.normal => TextDecoration.none,
          PJLinkTextDecoration.underline => TextDecoration.underline,
        },
      ),
    ),
    onPressed: onPressed,
    child: Text(text),
  );
}
