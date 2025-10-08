import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/buttons/pj_button_with_price.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/order_type.dart';
import 'package:widgetbook/widgetbook.dart';

final buttonsDirectory = [
  WidgetbookComponent(
    name: 'Buttons',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJAddButton',
        builder: (context) {
          final size = context.knobs.object.dropdown(
            options: PJAddButtonDimensions.values,
            initialOption: PJAddButtonDimensions.large,
            label: 'Size',
            labelBuilder: (size) => size.name,
          );
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: PJPaddingValue.l.value,
            children: [
              PJAddButton.pepperoncini(
                onPressed: context.knobs.boolean(label: 'Button 1 Enabled', initialValue: true) ? () {} : null,
                buttonDimensions: size,
              ),
              PJAddButton.papaGreen(
                onPressed: context.knobs.boolean(label: 'Button 2 Enabled', initialValue: true) ? () {} : null,
                buttonDimensions: size,
              ),
              PJAddButton.papaGreenWithDoughie(
                onPressed: context.knobs.boolean(label: 'Button 3 Enabled', initialValue: true) ? () {} : null,
                buttonDimensions: size,
              ),
            ],
          );
        },
      ),
      WidgetbookUseCase(name: 'PJCloseButton', builder: (context) => const PJCloseButton()),
      WidgetbookUseCase(name: 'PJBackButton', builder: (context) => const PJBackButton()),
      WidgetbookUseCase(
        name: 'PJIconButton',
        builder: (context) => PJIconButton(icon: const PJIcon(PJAssetIcon.carryout), onPressed: () {}),
      ),
      WidgetbookUseCase(
        name: 'PJFilledButton',
        builder: (context) {
          final color = context.knobs.object.dropdown(
            options: PJFilledButtonBackgroundColor.values,
            initialOption: PJFilledButtonBackgroundColor.papaGreenBase,
            label: 'Color',
            labelBuilder: (color) => color.name,
          );
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: PJPaddingValue.l.value,
            children: [
              PJFilledButton.small(
                context.knobs.string(label: 'Text Small', initialValue: 'Small'),
                onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
                backgroundColor: color,
              ),
              PJFilledButton.medium(
                context.knobs.string(label: 'Text Default', initialValue: 'Default'),
                onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
                backgroundColor: color,
              ),
              PJFilledButton.large(
                context.knobs.string(label: 'Text Large', initialValue: 'Large'),
                onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
                backgroundColor: color,
              ),
            ],
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJFilledIconButton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: PJPaddingValue.l.value,
          children: [
            PJFilledIconButton.small(
              context.knobs.string(label: 'Text Small', initialValue: 'Small'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJFilledIconButton.medium(
              context.knobs.string(label: 'Text Default', initialValue: 'Default'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJFilledIconButton.large(
              context.knobs.string(label: 'Text Large', initialValue: 'Large'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJOutlinedButton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: PJPaddingValue.l.value,
          children: [
            PJOutlinedButton.small(
              context.knobs.string(label: 'Text Small', initialValue: 'Small'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
            PJOutlinedButton.medium(
              context.knobs.string(label: 'Text Default', initialValue: 'Default'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
            PJOutlinedButton.large(
              context.knobs.string(label: 'Text Large', initialValue: 'Large'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJOutlinedIconButton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: PJPaddingValue.l.value,
          children: [
            PJOutlinedIconButton.small(
              context.knobs.string(label: 'Text Small', initialValue: 'Small'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () async {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJOutlinedIconButton.medium(
              context.knobs.string(label: 'Text Default', initialValue: 'Default'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () async {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJOutlinedIconButton.large(
              context.knobs.string(label: 'Text Large', initialValue: 'Large'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () async {} : null,
              icon: PJAssetIcon.carryout,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJTextButton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: PJPaddingValue.l.value,
          children: [
            PJTextButton.small(
              context.knobs.string(label: 'Text Small', initialValue: 'Small'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
            PJTextButton.medium(
              context.knobs.string(label: 'Text Default', initialValue: 'Default'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
            PJTextButton.large(
              context.knobs.string(label: 'Text Large', initialValue: 'Large'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJTextIconButton',
        builder: (context) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: PJPaddingValue.l.value,
          children: [
            PJTextIconButton.small(
              context.knobs.string(label: 'Text Small', initialValue: 'Small'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJTextIconButton.medium(
              context.knobs.string(label: 'Text Default', initialValue: 'Default'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
            PJTextIconButton.large(
              context.knobs.string(label: 'Text Large', initialValue: 'Large'),
              onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
              icon: PJAssetIcon.carryout,
            ),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJLink',
        builder: (context) {
          final decoration = context.knobs.object.dropdown(
            options: PJLinkTextDecoration.values,
            initialOption: PJLinkTextDecoration.normal,
            label: 'type',
            labelBuilder: (type) => type.name,
          );
          final color = context.knobs.object.dropdown(
            options: PJLinkColor.values,
            initialOption: PJLinkColor.blue,
            label: 'Color',
            labelBuilder: (color) => color.name,
          );
          final enabled = context.knobs.boolean(label: 'Enabled', initialValue: true);
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: PJPaddingValue.l.value,
            children: [
              PJLink.small('Small', onPressed: enabled ? () {} : null, color: color, decoration: decoration),
              PJLink.medium('Default', onPressed: enabled ? () {} : null, color: color, decoration: decoration),
              PJLink.large('Large', onPressed: enabled ? () {} : null, color: color, decoration: decoration),
            ],
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJButtonWithPrice',
        builder: (context) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PJButtonWithPrice(
                context.knobs.string(label: 'Button text', initialValue: 'Place order'),
                price: context.knobs.string(label: 'Price value', initialValue: r'$10.99'),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJOrderTypeButton',
        builder: (context) {
          final color = context.knobs.object.dropdown(
            options: PJOrderTypeButtonColor.values,
            initialOption: PJOrderTypeButtonColor.normal,
            label: 'Color',
            labelBuilder: (color) => color.name,
          );
          return PJOrderTypeButton(selectedOrderType: OrderType.delivery, onChangeOrderType: (orderType) {}, color: color);
        },
      ),
      WidgetbookUseCase(
        name: 'PJPopupMenuButton',
        builder: (context) => PJPopupMenuButton(
          options: [
            PJMenuOption(icon: const Icon(Icons.edit), text: 'Edit', onSelect: () {}),
            PJMenuOption(icon: const Icon(Icons.delete), text: 'Delete', onSelect: () {}),
          ],
        ),
      ),
      WidgetbookUseCase(
        name: 'PJAccordionButton',
        builder: (context) => PJAccordionButton(
          context.knobs.string(label: 'Text', initialValue: 'Accordion Button'),
          isExpanded: context.knobs.boolean(label: 'Is Expanded'),
          color: context.knobs.object.dropdown(
            label: 'Color',
            options: PJAccordionButtonColor.values,
            initialOption: PJAccordionButtonColor.blue,
            labelBuilder: (color) => switch (color) {
              PJAccordionButtonColor.blue => 'Blue',
              PJAccordionButtonColor.black => 'Black',
            },
          ),
          onPressed: () {},
        ),
      ),
    ],
  ),
];
