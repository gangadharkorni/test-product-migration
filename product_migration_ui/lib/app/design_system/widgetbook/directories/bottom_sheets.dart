import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final bottomSheetsDirectory = [
  WidgetbookComponent(
    name: 'Bottom Sheets',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJ Bottom Sheet',
        builder: (context) {
          final title = context.knobs.stringOrNull(label: 'Title');
          final header = context.knobs.boolean(label: 'Header');
          final content = context.knobs.boolean(label: 'Content');
          final handle = context.knobs.boolean(label: 'Handle');
          return Builder(
            builder: (context) => PJFilledButton.medium(
              'SHOW',
              onPressed: () async {
                await showPJBottomSheet(
                  context,
                  header: header
                      ? Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCEEAE1),
                            borderRadius: BorderRadius.only(topLeft: PJRadius.s.value, topRight: PJRadius.s.value),
                          ),
                          child: Row(
                            children: [
                              PJGap.xs(),
                              PJIcon(PJAssetIcon.checkMark, color: context.pjColors.papaGreenBase),
                              PJGap.xs(),
                              PJSarabunText.bodyCopyDefault('Deal added to cart', fontWeight: PJSarabunFontWeight.bold),
                              const Spacer(),
                              PJIconButton(icon: const PJIcon(PJAssetIcon.close), onPressed: Navigator.of(context).pop),
                              PJGap.xs(),
                            ],
                          ),
                        )
                      : null,
                  content: content
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              PJPappaSansText.h1('HEADER GOES HERE', color: context.pjColors.papaGreenBase, textAlign: TextAlign.center),
                              PJGap.m(),
                              PJSarabunText.bodyCopyDefault('Content text go here', textAlign: TextAlign.center),
                              PJGap.xxxl(),
                              PJFilledButton.medium('Primary', onPressed: () {}),
                              PJGap.m(),
                              PJLink.medium(
                                'Secondary',
                                onPressed: () {},
                                color: PJLinkColor.blue,
                                decoration: PJLinkTextDecoration.normal,
                              ),
                              PJGap.xxxl(),
                            ],
                          ),
                        )
                      : Container(height: 200),
                  title: title,
                  showDragHandle: handle,
                );
              },
            ),
          );
        },
      ),
    ],
  ),
];
