import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJDefaultDealCard extends StatelessWidget {
  const PJDefaultDealCard({
    required this.name,
    required this.description,
    required this.image,
    required this.salePrice,
    required this.regularPrice,
    required this.showStrikeThroughPrice,
    this.tag,
    super.key,
  });

  final String name;
  final String description;
  final String image;
  final String salePrice;
  final String regularPrice;
  final bool showStrikeThroughPrice;
  final String? tag;

  @override
  Widget build(BuildContext context) => PJCard(
    backgroundColor: context.pjColors.black50,
    borderColor: context.pjColors.black300,
    child: SizedBox(
      height: PJUiConstants.dealCardHeight,
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(topLeft: PJRadius.xs.value, bottomLeft: PJRadius.xs.value),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(topLeft: PJRadius.xs.value, bottomLeft: PJRadius.xs.value),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: PJPaddingValue.xs.value,
                bottom: PJPaddingValue.xxs.value,
                right: PJPaddingValue.xxxs.value,
                left: PJPaddingValue.xs.value,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (tag case final tag? when tag.isNotEmpty) ...[PJTag(tag, color: PJTagColor.red), PJGap.xxxs()],
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PJPappaSansText.h4(
                        name.toUpperCase(),
                        fontWeight: FontWeight.w500,
                        color: context.pjColors.black900,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      PJGap.xxxs(),
                      PJSarabunText.bodyCopyDefault(
                        description,
                        maxLines: tag.isNotNullNorEmpty ? 2 : 3,
                        overflow: TextOverflow.ellipsis,
                        color: context.pjColors.black900,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      PJPappyText.h3(
                        PJMonetaryUtils.getCurrencyOrText(salePrice),
                        color: context.pjColors.papaGreenBase,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (showStrikeThroughPrice) ...[
                        PJGap.xxxs(),
                        PJSarabunText.bodyCopyDefaultLineThrough(
                          PJMonetaryUtils.getValueWithCurrency(regularPrice),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          color: context.pjColors.black900,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.fromLTRB(0, PJPaddingValue.xxs.value, PJPaddingValue.xxs.value, 0),
              child: const PJIcon(PJAssetIcon.cardPlus, iconSize: PJIconSize.xl),
            ),
          ),
        ],
      ),
    ),
  );
}
