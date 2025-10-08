import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDealCard extends StatelessWidget {
  const PJDealCard({
    required this.image,
    required this.title,
    required this.onTap,
    required this.isLocked,
    this.label,
    this.price,
    this.regularMenuPrice,
    this.alternateColor = false,
    super.key,
  });

  final String image;
  final String title;
  final String? label;
  final String? price;
  final String? regularMenuPrice;
  final VoidCallback? onTap;
  final bool isLocked;
  final bool alternateColor;

  @override
  Widget build(BuildContext context) => PJBounceable(
    onTap: onTap,
    child: SizedBox(
      width: 166,
      child: ClipRRect(
        borderRadius: BorderRadius.all(PJRadius.xs.value),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(PJRadius.xs.value),
            color: alternateColor ? context.pjColors.black50 : context.pjColors.doughieBase,
            border: alternateColor ? BoxBorder.all(color: context.pjColors.black300) : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  if (isLocked) ...[
                    Container(height: 108, color: context.pjColors.papaGreenBase.withValues(alpha: 0.8)),
                    const Icon(Icons.lock, color: Colors.white, size: 50),
                  ],
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value, vertical: PJPaddingValue.xs.value),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (label case final label?) ...[PJTag(label, color: PJTagColor.red), PJGap.xxxs()],
                          PJPappaSansText.h5(
                            title.toUpperCase(),
                            color: context.pjColors.papaGreenBase,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (price != null) ...[
                            PJGap.xxs(),
                            const Spacer(),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                PJPappyText.h3(PJMonetaryUtils.getCurrencyOrText(price!), color: context.pjColors.papaGreenBase),
                                if (regularMenuPrice != null) ...[
                                  PJGap.xxs(),
                                  Expanded(
                                    child: PJSarabunText.bodyCopyDefaultLineThrough(
                                      PJMonetaryUtils.getValueWithCurrency(regularMenuPrice!),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      color: context.pjColors.black900,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ],
                      ),
                      if (!isLocked)
                        Positioned(
                          top: -30,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: alternateColor ? context.pjColors.black50 : context.pjColors.doughieBase,
                            ),
                            child: DecoratedBox(
                              decoration: BoxDecoration(shape: BoxShape.circle, color: context.pjColors.papaGreenBase),
                              child: Padding(
                                padding: EdgeInsets.all(PJPaddingValue.xxxs.value),
                                child: PJIcon(
                                  onTap == null ? PJAssetIcon.checkMark : PJAssetIcon.pjPlus,
                                  color: alternateColor ? context.pjColors.black50 : context.pjColors.doughieBase,
                                  iconSize: PJIconSize.m,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
