import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final assetsDirectory = [
  WidgetbookComponent(
    name: 'Assets',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJ Icons',
        builder: (context) => SafeArea(
          child: SingleChildScrollView(
            child: Wrap(
              children: PJAssetIcon.values
                  .map(
                    (icon) => Tooltip(
                      message: icon.value,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: PJIcon(icon, iconSize: PJIconSize.xxl),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJ Images',
        builder: (context) => Wrap(
          children: PJAssetImage.values.map((image) => Tooltip(message: image.value, child: PJImage(image))).toList(),
        ),
      ),
    ],
  ),
];
