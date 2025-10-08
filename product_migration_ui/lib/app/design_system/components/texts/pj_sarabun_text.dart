import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';

enum PJSarabunFontWeight {
  regular(FontWeight.normal),
  bold(FontWeight.bold);

  const PJSarabunFontWeight(this.weight);
  final FontWeight weight;
}

class PJSarabunText extends StatelessWidget {
  const PJSarabunText._(
    String text, {
    required PJTextStyle textStyle,
    Key? key,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) : _text = text,
       _textStyle = textStyle,
       _key = key,
       _textAlign = textAlign,
       _maxLines = maxLines,
       _overflow = overflow;

  factory PJSarabunText.caption(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunCaption(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.captionLink(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunCaption(fontWeight: fontWeight, color: color, decoration: TextDecoration.underline),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.legalese(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? textDecoration,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunLegalese(fontWeight: fontWeight, color: color, decoration: textDecoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.legaleseLink(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunLegalese(fontWeight: fontWeight, color: color, decoration: TextDecoration.underline),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopySmall(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? decoration,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopySmall(fontWeight: fontWeight, color: color, decoration: decoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopySmallLink(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopySmall(fontWeight: fontWeight, color: color, decoration: TextDecoration.underline),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopyDefault(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? textDecoration,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopyDefault(fontWeight: fontWeight, color: color, decoration: textDecoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopyDefaultLink(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopyDefault(fontWeight: fontWeight, color: color, decoration: TextDecoration.underline),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopyDefaultLineThrough(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopyDefault(fontWeight: fontWeight, color: color, decoration: TextDecoration.lineThrough),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopyLarge(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? textDecoration,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopyLarge(fontWeight: fontWeight, color: color, decoration: textDecoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.bodyCopyLargeLink(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunBodyCopyLarge(fontWeight: fontWeight, color: color, decoration: TextDecoration.underline),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.h5(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunH5(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.h4(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunH4(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.h3(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunH3(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJSarabunText.displayMedium(
    String text, {
    Key? key,
    PJSarabunFontWeight fontWeight = PJSarabunFontWeight.regular,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJSarabunText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.sarabunDisplayMedium(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  final String _text;
  final Key? _key;
  final PJTextStyle _textStyle;
  final TextAlign? _textAlign;
  final TextOverflow? _overflow;
  final int? _maxLines;

  @override
  Widget build(BuildContext context) =>
      Text(_text, key: _key, style: _textStyle, maxLines: _maxLines, textAlign: _textAlign, overflow: _overflow);
}
