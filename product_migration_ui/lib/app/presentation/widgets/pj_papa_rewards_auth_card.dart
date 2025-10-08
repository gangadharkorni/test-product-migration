import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJPapaRewardsAuthCard extends StatelessWidget {
  const PJPapaRewardsAuthCard({
    required this.onPressLogin,
    required this.onPressSignUp,
    this.title,
    this.subtitle,
    this.customSubtitle,
    super.key,
  }) : assert(subtitle != null || customSubtitle != null, 'At least one of subtitle or customSubtitle must be provided.');

  final void Function() onPressLogin;
  final void Function() onPressSignUp;
  final String? title;
  final String? subtitle;
  final PJRichText? customSubtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.all(PJPaddingValue.s.value),
      decoration: BoxDecoration(
        border: Border.all(color: context.pjColors.black300),
        borderRadius: BorderRadius.all(PJRadius.xxs.value),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const PJImage(PJAssetImage.papaRewardsStackedLight, width: 80),
              PJGap.xs(),
              Expanded(
                child: Column(
                  children: [
                    if (title != null) Align(alignment: Alignment.centerLeft, child: PJPappaSansText.h4(title!)),
                    if (subtitle != null) ...[PJSarabunText.bodyCopyLarge(subtitle!)],
                    if (customSubtitle != null) ...[customSubtitle!],
                  ],
                ),
              ),
            ],
          ),
          PJGap.m(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: PJOutlinedButton.small(l10n.logIn, onPressed: onPressLogin)),
              PJGap.xs(),
              Expanded(child: PJFilledButton.small(l10n.signUp, onPressed: onPressSignUp)),
            ],
          ),
        ],
      ),
    );
  }
}
