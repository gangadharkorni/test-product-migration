import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';

class PJPappaSansText extends StatelessWidget {
  const PJPappaSansText._(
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

  factory PJPappaSansText.caption(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansCaption(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.legalese(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansLegalese(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.bodyCopySmall(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? textDecoration,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansBodyCopySmall(fontWeight: fontWeight, color: color, decoration: textDecoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.bodyCopyDefault(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    TextDecoration? textDecoration,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansBodyCopyDefault(fontWeight: fontWeight, color: color, decoration: textDecoration),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.bodyCopyLarge(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansBodyCopyLarge(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.h5(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansH5(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.h4(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansH4(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.h3(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansH3(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.h2(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansH2(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.h1(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansH1(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.displayMedium(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansDisplayMedium(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.displayLarge(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansDisplayLarge(fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overflow,
  );

  factory PJPappaSansText.displayExtraLarge(
    String text, {
    Key? key,
    FontWeight? fontWeight,
    Color? color,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
  }) => PJPappaSansText._(
    text,
    key: key,
    maxLines: maxLines,
    textStyle: PJTextStyle.pappaSansDisplayExtraLarge(fontWeight: fontWeight, color: color),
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
