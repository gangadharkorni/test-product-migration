import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJGiftCard extends StatelessWidget {
  const PJGiftCard({this.onTap, super.key});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJBounceable(
      onTap: onTap,
      child: PJCard(
        child: Padding(
          padding: EdgeInsets.all(PJPaddingValue.xxxs.value),
          child: Row(
            children: [
              const PJIcon(PJAssetIcon.giftCard, iconSize: PJIconSize.xxxl),
              PJGap.xxs(),
              Expanded(child: PJSarabunText.bodyCopySmall(l10n.applyGiftCard, maxLines: 1, overflow: TextOverflow.ellipsis)),
              const PJIcon(PJAssetIcon.chevronRight, iconSize: PJIconSize.s),
            ],
          ),
        ),
      ),
    );
  }
}
