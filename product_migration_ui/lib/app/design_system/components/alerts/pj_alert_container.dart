import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJAlertContainer extends StatelessWidget {
  const PJAlertContainer({required this.type, required this.text, this.title, this.actionLabel, this.action, this.closeAction, super.key});

  final PJAlertType type;
  final String text;
  final String? title;
  final String? actionLabel;
  final VoidCallback? action;
  final VoidCallback? closeAction;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.fromLTRB(PJPaddingValue.xxs.value, PJPaddingValue.xxs.value, PJPaddingValue.xxxs.value, PJPaddingValue.xxs.value),
    decoration: BoxDecoration(
      color: switch (type) {
        PJAlertType.success => const Color(0xFFF1F7F5),
        PJAlertType.error => const Color(0xFFF8E9E9),
        PJAlertType.warning => context.pjColors.orange10,
        PJAlertType.information => const Color(0xFFECF0FC),
      },
      borderRadius: BorderRadius.all(PJRadius.xs.value),
      border: Border.all(
        color: switch (type) {
          PJAlertType.success => context.pjColors.papaGreenBase,
          PJAlertType.error => context.pjColors.redBase,
          PJAlertType.warning => context.pjColors.orangeBase,
          PJAlertType.information => context.pjColors.blueBase,
        },
      ),
    ),
    child: Row(
      children: [
        switch (type) {
          PJAlertType.success => PJIcon(PJAssetIcon.checkMark, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
          PJAlertType.error => PJIcon(PJAssetIcon.error, color: context.pjColors.redBase, iconSize: PJIconSize.xl),
          PJAlertType.warning => PJIcon(PJAssetIcon.warning, color: context.pjColors.black900, iconSize: PJIconSize.xl),
          PJAlertType.information => PJIcon(PJAssetIcon.iconInfo, color: context.pjColors.blueBase, iconSize: PJIconSize.xl),
        },
        PJGap.xs(),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title case final title?)
                PJSarabunText.bodyCopyLarge(title, fontWeight: PJSarabunFontWeight.bold, color: context.pjColors.black900),
              PJSarabunText.bodyCopyLarge(text, color: context.pjColors.black900),
            ],
          ),
        ),
        if (actionLabel case final actionLabel? when action != null) ...[
          PJLink.large(actionLabel, onPressed: action, color: PJLinkColor.blue, decoration: PJLinkTextDecoration.normal),
          PJGap.xs(),
          Container(
            height: 32,
            width: 1,
            color: switch (type) {
              PJAlertType.success => context.pjColors.papaGreenBase,
              PJAlertType.error => context.pjColors.redBase,
              PJAlertType.warning => context.pjColors.orangeBase,
              PJAlertType.information => context.pjColors.blueBase,
            },
          ),
        ],
        if (closeAction != null)
          PJIconButton(
            icon: const PJIcon(PJAssetIcon.close, iconSize: PJIconSize.xl),
            onPressed: closeAction,
          ),
      ],
    ),
  );
}
