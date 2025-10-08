import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final textsDirectory = [
  WidgetbookComponent(
    name: 'Texts',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJPappaSansText',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJPappaSansText.h1('H1'),
            PJPappaSansText.h2('H2'),
            PJPappaSansText.h3('H3'),
            PJPappaSansText.h4('H4'),
            PJPappaSansText.h5('H5'),
            PJPappaSansText.bodyCopyLarge('Large'),
            PJPappaSansText.bodyCopyDefault('Default'),
            PJPappaSansText.bodyCopySmall('Small'),
            PJPappaSansText.legalese('Legalese'),
            PJPappaSansText.caption('Caption'),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJPappyText',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJPappyText.h1('H1'),
            PJPappyText.h2('H2'),
            PJPappyText.h3('H3'),
            PJPappyText.h4('H4'),
            PJPappyText.h5('H5'),
            PJPappyText.bodyCopyLarge('Large'),
            PJPappyText.bodyCopyDefault('Default'),
            PJPappyText.bodyCopySmall('Small'),
            PJPappyText.legalese('Legalese'),
            PJPappyText.caption('Caption'),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJSarabunText',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJSarabunText.h5('H5'),
            PJSarabunText.bodyCopyLarge('Large'),
            PJSarabunText.bodyCopyDefault('Default'),
            PJSarabunText.bodyCopySmall('Small'),
            PJSarabunText.legalese('Legalese'),
            PJSarabunText.caption('Caption'),
          ],
        ),
      ),
    ],
  ),
];
