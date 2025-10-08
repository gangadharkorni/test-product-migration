import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';

class PJPappyText extends StatelessWidget {
  const PJPappyText._(String text, {required PJTextStyle textStyle, Key? key, TextAlign? textAlign, TextOverflow? overflow, int? maxLines})
    : _text = text,
      _textStyle = textStyle,
      _key = key,
      _textAlign = textAlign,
      _maxLines = maxLines,
      _overflow = overflow;

  factory PJPappyText.caption(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyCaption(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.legalese(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyLegalese(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.bodyCopySmall(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyBodyCopySmall(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.bodyCopyDefault(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyBodyCopyDefault(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.bodyCopyLarge(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyBodyCopyLarge(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.h5(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyH5(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.h4(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyH4(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.h3(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyH3(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.h2(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyH2(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.h1(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyH1(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.displayMedium(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyDisplayMedium(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappyText.displayHuge(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappyText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappyDisplayHuge(fontWeight: fontWeight, color: color),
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
