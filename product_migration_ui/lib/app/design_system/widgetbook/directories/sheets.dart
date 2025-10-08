import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final sheetsDirectory = [
  WidgetbookComponent(
    name: 'Sheets',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJActionSheet',
        builder: (context) => Builder(
          builder: (context) {
            final title = context.knobs.string(label: 'Title', initialValue: 'Action Sheet Title');
            return PJFilledButton.medium(
              'SHOW',
              onPressed: () => showPJActionSheet<String>(
                context,
                title: title,
                actions: [
                  const PJSheetAction(title: 'Action 1'),
                  const PJSheetAction(title: 'Action 2'),
                  const PJSheetAction(title: 'Action 3'),
                  const PJSheetAction(title: 'Action 4'),
                  const PJSheetAction(title: 'Action 5'),
                ],
              ),
            );
          },
        ),
      ),
    ],
  ),
];
