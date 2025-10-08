import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final dialogsDirectory = [
  WidgetbookComponent(
    name: 'Dialogs',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'General Dialog',
        builder: (context) => Builder(
          builder: (context) {
            final title = context.knobs.string(label: 'Title', initialValue: 'YEAH');
            final content = context.knobs.string(label: 'Content', initialValue: 'Content goes here');
            final image = context.knobs.boolean(label: 'Image');
            final icon = context.knobs.boolean(label: 'Icon');
            final primaryAction = context.knobs.boolean(label: 'Primary Action');
            final secondaryAction = context.knobs.boolean(label: 'Secondary Action');
            return PJFilledButton.medium(
              'SHOW',
              onPressed: () async {
                await showPJDialog(
                  context,
                  assetImage: image ? PJAssetImage.applyPromoDefaultImage : null,
                  icon: icon ? const PJIcon(PJAssetIcon.timer, iconSize: PJIconSize.xxxl) : null,
                  title: title,
                  content: PJSarabunText.bodyCopyLarge(content, textAlign: TextAlign.center),
                  actions: [
                    if (secondaryAction) PJOutlinedButton.medium('Secondary', onPressed: () {}),
                    if (primaryAction) PJFilledButton.medium('Primary', onPressed: () {}),
                  ],
                );
              },
            );
          },
        ),
      ),
      WidgetbookUseCase(
        name: 'Ok Dialog',
        builder: (context) => Builder(
          builder: (context) {
            final title = context.knobs.string(label: 'Title', initialValue: 'Dialog Title');
            final okMessage = context.knobs.string(label: 'Content', initialValue: 'Put here the content of the dialog!');
            return PJFilledButton.medium(
              'SHOW',
              onPressed: () => showPJOkDialog(context, title: title, text: okMessage),
            );
          },
        ),
      ),
      WidgetbookUseCase(
        name: 'Two Actions Dialog',
        builder: (context) => Builder(
          builder: (context) {
            final title = context.knobs.string(label: 'Title', initialValue: 'Dialog Title');
            final content = context.knobs.string(label: 'Content', initialValue: 'Dialog Content');
            final primaryActionText = context.knobs.string(label: 'Primary', initialValue: 'Primary');
            final secondaryActionText = context.knobs.string(label: 'Secondary', initialValue: 'Secondary');
            return PJFilledButton.medium(
              'SHOW',
              onPressed: () => showPJTwoActionsDialog(
                context,
                title: title,
                content: Column(mainAxisSize: MainAxisSize.min, children: [PJSarabunText.bodyCopyDefault(content)]),
                primaryActionText: primaryActionText,
                onPrimaryButtonPressed: () {},
                secondaryActionText: secondaryActionText,
                onSecondaryButtonPressed: () {},
              ),
            );
          },
        ),
      ),
    ],
  ),
];
