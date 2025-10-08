import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_app_bar_step.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_step_data.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_multi_item_deal_app_bar.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final appBarsDirectory = [
  WidgetbookComponent(
    name: 'App Bars',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJAppBar',
        builder: (context) {
          final hasActions = context.knobs.boolean(label: 'With Actions?');
          return Scaffold(
            appBar: PJAppBar(
              title: context.knobs.string(label: 'AppBar Title', initialValue: 'AppBar Title'),
              actions: hasActions
                  ? [
                      const PJIcon(PJAssetIcon.delivery, iconSize: PJIconSize.xl),
                      PJGap.xs(),
                      const PJIcon(PJAssetIcon.carryout, iconSize: PJIconSize.xl),
                      PJGap.s(),
                    ]
                  : [],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJMultiItemDealAppBar',
        builder: (context) {
          final numberOfSteps = context.knobs.int.slider(label: 'Number of Steps', initialValue: 1, max: 10);
          final currentStep = context.knobs.int.slider(label: 'Current Step', initialValue: 1, max: 10);
          final steps = List.generate(
            numberOfSteps,
            (counter) =>
                PJDealStepData(bubbleText: '${counter + 1}', isCurrentStep: currentStep == counter, description: 'Item ${counter + 1}'),
          );
          return Scaffold(
            backgroundColor: context.pjColors.black50,
            appBar: PJMultiItemDealAppBar(
              title: 'BUILD \nMY DEAL',
              numberItemsAdded: currentStep,
              itemsAddedText: ' Items added',
              steps: steps,
              onPressBack: () {},
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJDealAppBarItem',
        builder: (context) {
          final data = PJDealStepData(
            bubbleText: context.knobs.string(label: 'Bubble Text', initialValue: '1'),
            isCurrentStep: context.knobs.boolean(label: 'isCurrentStep', initialValue: true),
            description: context.knobs.string(label: 'Description', initialValue: 'Item 1'),
            imageUrl: context.knobs.stringOrNull(
              label: 'ImageUrl',
              initialValue: 'https://www.papajohns.com/static-assets/a/images/web/product/pizzas/sausage.webp',
            ),
            showMore: context.knobs.boolean(label: 'Show More Variation'),
          );
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [PJDealAppBarStep(data: data)],
          );
        },
      ),
    ],
  ),
];
