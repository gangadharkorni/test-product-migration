import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final textFieldsDirectory = [
  WidgetbookComponent(
    name: 'Text Fields',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJTextField',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: PJTextField(
            initialValue: context.knobs.string(label: 'Text'),
            enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
            label: context.knobs.string(label: 'Label'),
            hint: context.knobs.string(label: 'Hint'),
            helperText: context.knobs.string(label: 'Helper'),
            validator: (value) => (value?.contains('error') ?? false) ? value : null,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJPasswordTextField',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: PJPasswordTextField(
            initialValue: context.knobs.string(label: 'Text'),
            enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
            label: context.knobs.string(label: 'Label'),
            hint: context.knobs.string(label: 'Hint'),
            helperText: context.knobs.string(label: 'Helper'),
            validator: (value) => (value?.contains('error') ?? false) ? value : null,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJTypeAheadTextField',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: PJTypeAheadTextField<String>(
            label: context.knobs.string(label: 'Label'),
            itemBuilder: (_, value) => PJDefaultListTile(title: value, onTap: () {}),
            onItemSelected: (value) {},
            onSearch: (input) async => List.generate(20, (i) => i.toString()).where((value) => value.contains(input)).toList(),
          ),
        ),
      ),
    ],
  ),
];
