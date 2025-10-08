import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final loadingDirectory = [
  WidgetbookComponent(
    name: 'Loading',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJLoadingIndicator',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(context.pjColors.papaGreen900)),
            PJGap.m(),
            CupertinoActivityIndicator(color: context.pjColors.papaGreenBase),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJSkeleton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza Better')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza Better Better')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza Better Better Better')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza Better Better')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza Better')),
            PJSkeleton(child: PJSarabunText.h5('Create Your Own Pizza')),
          ],
        ),
      ),
    ],
  ),
];
