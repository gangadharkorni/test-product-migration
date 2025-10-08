import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/list_tiles/pj_order_details_list_tile.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final listTilesDirectory = [
  WidgetbookComponent(
    name: 'ListTiles',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJListTile',
        builder: (context) {
          final hasLeading = context.knobs.boolean(label: 'Leading?');
          final hasTrailing = context.knobs.boolean(label: 'Trailing?');
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
            child: PJListTile(
              title: context.knobs.string(label: 'Title', initialValue: 'Title'),
              subtitle: PJSarabunText.bodyCopyDefault(context.knobs.stringOrNull(label: 'Subtitle', initialValue: 'Subtitle') ?? ''),
              leading: hasLeading ? const PJIcon(PJAssetIcon.carryout) : null,
              trailing: hasTrailing ? const PJIcon(PJAssetIcon.delivery) : null,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJSwitchListTile',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: PJSwitchListTile(
            onChanged: (value) {},
            isSelected: context.knobs.boolean(label: 'Selected?'),
            title: context.knobs.string(label: 'Title', initialValue: 'Title'),
            subtitle: context.knobs.stringOrNull(label: 'Subtitle', initialValue: 'Subtitle'),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJStepItemListTile',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: PJStepItemListTile(
            step: context.knobs.int.slider(label: 'Step', min: 1, max: 10, initialValue: 1),
            title: context.knobs.string(label: 'Title', initialValue: 'Select your 2 Liter Drink'),
            enabled: context.knobs.boolean(label: 'Enabled', initialValue: true),
            onPressed: () {},
            optionalLabel: context.knobs.boolean(label: 'Optional') ? 'Optional' : null,
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJSelectedItemListTile',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              PJSelectedItemListTile(
                image: 'image',
                title: context.knobs.string(label: 'Title', initialValue: 'Your Selected Item'),
                regularPrice: r'$6.99',
                canReplaceProduct: false,
                onPressed: () {},
                onRemovePressed: () {},
                onReplacePressed: () {},
              ),
              PJSelectedItemListTile(
                image: 'image',
                title: context.knobs.string(label: 'Title', initialValue: 'Your Selected Item'),
                discountPrice: r'$6.99',
                strikeTroughPrice: r'$11.79',
                canReplaceProduct: false,
                onPressed: () {},
                onRemovePressed: () {},
                onReplacePressed: () {},
              ),
              PJSelectedItemListTile(
                image: 'image',
                title: context.knobs.string(label: 'Title', initialValue: 'Your Selected Item'),
                strikeTroughPrice: r'$11.79',
                canReplaceProduct: false,
                onPressed: () {},
                onRemovePressed: () {},
                onReplacePressed: () {},
              ),
            ],
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJOrderDetailsListTile',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PJOrderDetailsListTile(
                icon: PJAssetIcon.locationOn,
                mainText: context.knobs.string(label: 'Row 1 Label', initialValue: '2697 Spring Road SE, Smyrna, GA 30080-3019'),
                currentSelectionText: context.knobs.stringOrNull(label: 'Row 1 Pill Text', initialValue: 'ASAP'),
                onTap: () {},
                showDivider: context.knobs.boolean(label: 'Show Dividers', initialValue: true),
              ),
              PJOrderDetailsListTile(
                icon: PJAssetIcon.clock,
                mainText: context.knobs.string(label: 'Row 2 Label', initialValue: 'Time'),
                currentSelectionText: context.knobs.stringOrNull(label: 'Pill Text', initialValue: 'ASAP'),
                onTap: () {},
                showDivider: context.knobs.boolean(label: 'Show Dividers', initialValue: true),
              ),
              PJOrderDetailsListTile(
                icon: PJAssetIcon.carryout,
                mainText: context.knobs.string(label: 'Row 3 Label', initialValue: 'Carryout Options:'),
                currentSelectionText: context.knobs.stringOrNull(label: 'Pill Text', initialValue: 'ASAP'),
                onTap: () {},
                showDivider: context.knobs.boolean(label: 'Show Dividers', initialValue: true),
              ),
            ],
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJAccordionListTile',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PJAccordionListTile(
                title: context.knobs.string(label: 'Title', initialValue: 'Who Can Join Papa Rewards?'),
                expandedText: context.knobs.string(
                  label: 'Expanded Text',
                  initialValue:
                      'Any Papa John’s customer in the United States and Canada is eligible for participation in the Papa Rewards program.',
                ),
                colorVariation: AccordionColorVariation.black,
                showDivider: context.knobs.boolean(label: 'Show Dividers', initialValue: true),
              ),
              PJAccordionListTile(
                title: context.knobs.string(label: 'Title', initialValue: 'Who Can Join Papa Rewards?'),
                expandedText: context.knobs.string(
                  label: 'Expanded Text',
                  initialValue:
                      'Any Papa John’s customer in the United States and Canada is eligible for participation in the Papa Rewards program.',
                ),
                colorVariation: AccordionColorVariation.blue,
                showDivider: context.knobs.boolean(label: 'Show Dividers', initialValue: true),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
];
