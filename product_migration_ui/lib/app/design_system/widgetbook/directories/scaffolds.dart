import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final scaffoldsDirectory = [
  WidgetbookComponent(
    name: 'Scaffolds',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJScaffoldWithBackgroundImage',
        builder: (context) => PJScaffoldWithBackgroundImage(
          image: PJAssetImage.applyPromoDefaultImage,
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PJPappaSansText.bodyCopyLarge('Content here', color: Colors.white),
              PJPappaSansText.bodyCopyLarge('Content here', color: Colors.white),
              PJPappaSansText.bodyCopyLarge('Content here', color: Colors.white),
              PJPappaSansText.bodyCopyLarge('Content here', color: Colors.white),
            ],
          ),
        ),
      ),
    ],
  ),
];
