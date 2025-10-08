import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/tokens/tokens.dart';
import 'package:widgetbook/widgetbook.dart';

final tokensDirectory = [
  WidgetbookComponent(
    name: 'Tokens',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJ Gaps',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: PJGapValue.values
              .map(
                (gap) => Container(
                  padding: EdgeInsets.only(bottom: PJPaddingValue.xs.value),
                  color: Theme.of(context).colorScheme.primary,
                  height: 10,
                  width: gap.value,
                ),
              )
              .toList(),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJ Paddings',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: PJPaddingValue.values
              .map(
                (padding) => Container(
                  padding: EdgeInsets.only(bottom: padding.value),
                  color: Theme.of(context).colorScheme.primary,
                  height: 10,
                  width: padding.value,
                ),
              )
              .toList(),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJ Light Colors',
        builder: (context) => SingleChildScrollView(
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: PJColors.values
                .map(
                  (color) => Tooltip(
                    message: color.name,
                    child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(60), color: color.lightColor),
                      height: 60,
                      width: 60,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJ Dark Colors',
        builder: (context) => SingleChildScrollView(
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: PJColors.values
                .map(
                  (color) => Tooltip(
                    message: color.name,
                    child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(60), color: color.darkColor),
                      height: 60,
                      width: 60,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    ],
  ),
];
