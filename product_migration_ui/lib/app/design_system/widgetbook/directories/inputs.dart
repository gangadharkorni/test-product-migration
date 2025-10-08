import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_number_input/pj_number_input.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_quantity_input.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';
import 'package:widgetbook/widgetbook.dart';

final inputsDirectory = [
  WidgetbookComponent(
    name: 'Inputs',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJSwitch',
        builder: (context) => PJSwitch(
          isSelected: context.knobs.boolean(label: 'Value'),
          onChanged: context.knobs.boolean(label: 'Enabled', initialValue: true) ? (value) {} : null,
        ),
      ),
      WidgetbookUseCase(
        name: 'PJCheckBox',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJCheckBox(value: false, onChanged: (value) {}),
            PJCheckBox(value: null, onChanged: (value) {}),
            const PJCheckBox(value: null, onChanged: null),
            PJCheckBox(value: true, onChanged: (value) {}),
            const PJCheckBox(value: true, onChanged: null),
            const PJCheckBox(value: false, onChanged: null),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJRadioGroup',
        builder: (context) {
          const items = ['Option 1', 'Option 2', 'Option 3'];
          const radioPosition = PJRadioPosition.values;
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: PJRadioGroup(
                  onPickedItem: (value) {},
                  selectedValue: 'Option 1',
                  radioPosition: context.knobs.object.dropdown(
                    label: 'Radio Position',
                    options: radioPosition,
                    initialOption: PJRadioPosition.leading,
                    labelBuilder: (value) => value.name,
                  ),
                  items: items.map((item) => PJRadioGroupItem(label: item, value: item, enabled: item != 'Option 3')).toList(),
                ),
              ),
            ],
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJDropDown',
        builder: (context) {
          const items = Country.values;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: PJDropDown<Country>(
              items: items,
              enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
              selectedItem: context.knobs.object.dropdown(label: 'Title', options: items),
              onPickedItem: (item) {},
              itemAsString: (item) => item.name,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJDropDown with Search',
        builder: (context) {
          const items = Country.values;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: PJDropDown<Country>(
              items: items,
              enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
              selectedItem: context.knobs.object.dropdown(label: 'Title', options: items),
              onPickedItem: (item) {},
              itemAsString: (item) => item.name,
              filterFn: (item, filter) => item.name.toLowerCase().contains(filter.toLowerCase()),
            ),
          );
        },
      ),
      WidgetbookUseCase(name: 'PJPinput', builder: (context) => const PJPinput(length: 11)),
      WidgetbookUseCase(
        name: 'PJInputGroup',
        builder: (context) => Padding(
          padding: const EdgeInsets.all(18),
          child: PJInputGroup(
            buttonText: 'Apply',
            onButtonPressed: (value) {},
            validator: (value) => (value?.contains('error') ?? false) ? value : null,
            enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJCreditCardInput',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(18),
              child: PJCreditCardInput(
                label: 'Credit Card Information',
                cardNumberHint: 'Enter Your Card Number',
                expiryHint: 'MM/YY',
                cvvHint: 'CVV',
                onFormCompleted: (cartData) {},
                expiryValidator: (expiry) => null,
                cardNumberValidator: (cardNumber) => null,
                supportedCardLengths: const [15, 16, 19],
              ),
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJNumberInput',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJNumberInput(
              initialQuantity: context.knobs.int.slider(label: 'Quantity', initialValue: 1, min: 1, max: 10),
              maximumQuantity: context.knobs.int.slider(label: 'Max Quantity', initialValue: 10),
              quantityText: 'ct',
              outOfLimitText: 'Out of limit',
              onQuantityChanged: context.knobs.boolean(label: 'Enabled', initialValue: true) ? (quantity) {} : null,
              colorVariation: PJNumberInputColor.papaGreen,
              secondsToAutoCollapse: context.knobs.int.slider(label: 'Seconds To Auto Collapse', initialValue: 2, min: 1),
            ),
            PJGap.s(),
            PJNumberInput(
              initialQuantity: context.knobs.int.slider(label: 'Quantity', initialValue: 1, min: 1, max: 10),
              maximumQuantity: context.knobs.int.slider(label: 'Max Quantity', initialValue: 10),
              quantityText: 'ct',
              outOfLimitText: 'Out of limit',
              onQuantityChanged: context.knobs.boolean(label: 'Enabled', initialValue: true) ? (quantity) {} : null,
              colorVariation: PJNumberInputColor.white,
              secondsToAutoCollapse: context.knobs.int.slider(label: 'Seconds To Auto Collapse', initialValue: 2, min: 1),
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJQuantityInput',
        builder: (context) => PJQuantityInput(itemsQuantity: 20, onQuantityChanged: (quantity) {}),
      ),
    ],
  ),
];
