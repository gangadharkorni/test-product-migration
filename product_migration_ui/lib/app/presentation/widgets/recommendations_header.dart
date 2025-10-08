import 'package:flutter/widgets.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class RecommendationsHeader extends StatelessWidget {
  const RecommendationsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.pjColors.green50,
        borderRadius: BorderRadius.only(topLeft: PJRadius.s.value, topRight: PJRadius.s.value),
      ),
      child: Column(
        children: [
          PJGap.xxs(),
          Container(
            height: 4,
            width: 50,
            decoration: BoxDecoration(color: context.pjColors.papaGreenBase, borderRadius: BorderRadius.all(PJRadius.xxs.value)),
          ),
          Row(
            children: [
              PJGap.xs(),
              PJIcon(PJAssetIcon.success, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.l),
              PJGap.xs(),
              PJPappaSansText.bodyCopyLarge(l10n.itemAddedToCart),
              const Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: PJPaddingValue.xxxs.value),
                child: PJIconButton(icon: const PJIcon(PJAssetIcon.close), onPressed: Navigator.of(context).pop),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
