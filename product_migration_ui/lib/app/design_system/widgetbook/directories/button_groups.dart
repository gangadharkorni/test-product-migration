import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';
import 'package:widgetbook/widgetbook.dart';

final buttonGroupsDirectory = [
  WidgetbookComponent(
    name: 'Button Groups',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJPaymentMethodSelector',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJPaymentMethodSelector(paymentMethodsOptions: PJPaymentMethodOption.values, onChangedPaymentMethodOption: (option) {}),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJTipSelector',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJTipSelector(
              tips: const [
                PJTip(percentage: 10, amount: 1.35, isCustom: false),
                PJTip(percentage: 15, amount: 2.29, isCustom: false),
                PJTip(percentage: 20, amount: 3.06, isCustom: false),
                PJTip(percentage: 25, amount: 3.98, isCustom: false),
                PJTip(percentage: 0, amount: 0, isCustom: true),
              ],
              customLabel: 'Custom',
              applyLabel: 'Apply',
              onChangedTip: (value) {},
              onApplyCustomTip: print,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJButtonGroup',
        builder: (context) {
          const items = Country.values;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: PJButtonGroup<Country>(
              options: items,
              onOptionSelected: print,
              itemAsString: (item) => item.name,
              isOptionSelected: (item) => item == items.first,
            ),
          );
        },
      ),
    ],
  ),
];
