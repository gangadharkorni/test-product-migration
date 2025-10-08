import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final alertsDirectory = [
  WidgetbookComponent(
    name: 'Alerts',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJAlert',
        builder: (context) {
          final type = context.knobs.object.dropdown(
            options: PJAlertType.values,
            initialOption: PJAlertType.success,
            label: 'Type',
            labelBuilder: (type) => type.name,
          );
          final withAction = context.knobs.boolean(label: 'Action');
          return Scaffold(
            body: Center(
              child: Builder(
                builder: (context) => PJFilledButton.medium(
                  'SHOW',
                  onPressed: () => ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(PJAlert(context, type: type, text: 'Text', actionLabel: 'Action', action: withAction ? () {} : null)),
                ),
              ),
            ),
          );
        },
      ),
    ],
  ),
];
