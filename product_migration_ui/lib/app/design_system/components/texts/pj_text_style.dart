import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/components.dart';

class PJTextStyle extends TextStyle {
  PJTextStyle.pappaSansCaption({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.caption.size, height: PJTextSize.caption.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansLegalese({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.legalese.size, height: PJTextSize.legalese.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansBodyCopySmall({super.fontWeight, super.color, super.letterSpacing, super.decoration})
    : super(fontSize: PJTextSize.bodyCopySmall.size, height: PJTextSize.bodyCopySmall.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansBodyCopyDefault({super.fontWeight, super.color, super.letterSpacing, super.decoration})
    : super(
        fontSize: PJTextSize.bodyCopyDefault.size,
        height: PJTextSize.bodyCopyDefault.lineHeight,
        fontFamily: PJFont.papaSans.fontFamily,
      );

  PJTextStyle.pappaSansBodyCopyLarge({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.bodyCopyLarge.size, height: PJTextSize.bodyCopyLarge.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansH5({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.h5.size, height: PJTextSize.h5.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansH4({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.h4.size, height: PJTextSize.h4.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansH3({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.h3.size, height: PJTextSize.h3.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansH2({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.h2.size, height: PJTextSize.h2.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansH1({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.h1.size, height: PJTextSize.h1.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansDisplayMedium({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.displayMedium.size, height: PJTextSize.displayMedium.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansDisplayLarge({super.fontWeight, super.color, super.letterSpacing})
    : super(fontSize: PJTextSize.displayLarge.size, height: PJTextSize.displayLarge.lineHeight, fontFamily: PJFont.papaSans.fontFamily);

  PJTextStyle.pappaSansDisplayExtraLarge({super.fontWeight, super.color, super.letterSpacing})
    : super(
        fontSize: PJTextSize.displayExtraLarge.size,
        height: PJTextSize.displayExtraLarge.lineHeight,
        fontFamily: PJFont.papaSans.fontFamily,
      );

  PJTextStyle.pappyCaption({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.caption.size, height: PJTextSize.caption.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyLegalese({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.legalese.size, height: PJTextSize.legalese.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyBodyCopySmall({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.bodyCopySmall.size, height: PJTextSize.bodyCopySmall.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyBodyCopyDefault({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.bodyCopyDefault.size, height: PJTextSize.bodyCopyDefault.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyBodyCopyLarge({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.bodyCopyLarge.size, height: PJTextSize.bodyCopyLarge.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyH5({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.h5.size, height: PJTextSize.h5.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyH4({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.h4.size, height: PJTextSize.h4.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyH3({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.h3.size, height: PJTextSize.h3.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyH2({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.h2.size, height: PJTextSize.h2.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyH1({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.h1.size, height: PJTextSize.h1.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyDisplayMedium({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.displayMedium.size, height: PJTextSize.displayMedium.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.pappyDisplayHuge({super.fontWeight, super.color})
    : super(fontSize: PJTextSize.displayHuge.size, height: PJTextSize.displayHuge.lineHeight, fontFamily: PJFont.pappy.fontFamily);

  PJTextStyle.sarabunCaption({PJSarabunFontWeight? fontWeight, super.color, super.decoration})
    : super(
        fontSize: PJTextSize.caption.size,
        height: PJTextSize.caption.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunLegalese({PJSarabunFontWeight? fontWeight, super.color, super.decoration})
    : super(
        fontSize: PJTextSize.legalese.size,
        height: PJTextSize.legalese.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunBodyCopySmall({PJSarabunFontWeight? fontWeight, super.color, super.decoration})
    : super(
        fontSize: PJTextSize.bodyCopySmall.size,
        height: PJTextSize.bodyCopySmall.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunBodyCopyDefault({PJSarabunFontWeight? fontWeight, super.color, super.decoration})
    : super(
        fontSize: PJTextSize.bodyCopyDefault.size,
        height: PJTextSize.bodyCopyDefault.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunBodyCopyLarge({PJSarabunFontWeight? fontWeight, super.color, super.decoration})
    : super(
        fontSize: PJTextSize.bodyCopyLarge.size,
        height: PJTextSize.bodyCopyLarge.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunH5({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.h5.size,
        height: PJTextSize.h5.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunH4({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.h4.size,
        height: PJTextSize.h4.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunH3({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.h3.size,
        height: PJTextSize.h3.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunH2({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.h2.size,
        height: PJTextSize.h2.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunH1({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.h1.size,
        height: PJTextSize.h1.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );

  PJTextStyle.sarabunDisplayMedium({PJSarabunFontWeight? fontWeight, super.color})
    : super(
        fontSize: PJTextSize.displayMedium.size,
        height: PJTextSize.displayMedium.lineHeight,
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: fontWeight?.weight ?? PJSarabunFontWeight.regular.weight,
      );
}
