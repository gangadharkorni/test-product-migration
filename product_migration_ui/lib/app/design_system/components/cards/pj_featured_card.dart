import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJFeaturedCard extends StatelessWidget {
  const PJFeaturedCard({
    required this.name,
    required this.description,
    required this.image,
    required this.salePrice,
    required this.colorVariation,
    required this.regularPrice,
    required this.showStrikeThroughPrice,
    this.onPlusIconTap,
    this.size,
    this.tag,
    super.key,
  });

  final String name;
  final String description;
  final String image;
  final String salePrice;
  final PJFeaturedCardColor colorVariation;
  final String regularPrice;
  final bool showStrikeThroughPrice;
  final String? size;
  final String? tag;
  final VoidCallback? onPlusIconTap;

  @override
  Widget build(BuildContext context) => PJCard(
    backgroundColor: _getBackgroundColor(context),
    borderColor: _getBorderColor(context),
    child: Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(PJPaddingValue.xs.value),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 139),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (tag case final tag? when tag.isNotEmpty) ...[PJTag(tag, color: PJTagColor.red), PJGap.xxxs()],
                      PJPappaSansText.h4(
                        name.toUpperCase(),
                        fontWeight: FontWeight.w500,
                        color: _getTitleTextColor(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      PJGap.xxxs(),
                      PJSarabunText.bodyCopyDefault(
                        description,
                        maxLines: tag.isNotNullNorEmpty ? 3 : 4,
                        overflow: TextOverflow.ellipsis,
                        color: _getDescriptionTextColor(context),
                      ),
                      const Spacer(),
                      if (salePrice.isNotNullNorEmpty)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            if (colorVariation == PJFeaturedCardColor.papaGreen)
                              PJOutlineText(PJMonetaryUtils.getCurrencyOrText(salePrice))
                            else
                              PJPappyText.h3(
                                PJMonetaryUtils.getCurrencyOrText(salePrice),
                                color: context.pjColors.papaGreenBase,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if (showStrikeThroughPrice) ...[
                              PJGap.xxs(),
                              DefaultTextStyle.merge(
                                style: TextStyle(decorationColor: _getDescriptionTextColor(context)),
                                child: PJSarabunText.bodyCopyLarge(
                                  PJMonetaryUtils.getValueWithCurrency(regularPrice),
                                  maxLines: 1,
                                  color: _getDescriptionTextColor(context),
                                  textDecoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                            if (size.isNotNullNorEmpty) ...[
                              PJGap.xxxs(),
                              PJSarabunText.bodyCopyLarge(
                                '($size)',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                color: _getDescriptionTextColor(context),
                              ),
                            ],
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              PJGap.m(),
              DecoratedBox(
                decoration: BoxDecoration(borderRadius: BorderRadius.all(PJRadius.xs.value)),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(PJRadius.xs.value),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 8,
          top: 8,
          child: GestureDetector(
            onTap: onPlusIconTap,
            child: Container(
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(shape: BoxShape.circle, color: _getIconColor(context)),
              child: PJIcon(PJAssetIcon.plus, color: _getTitleTextColor(context), iconSize: PJIconSize.xxl),
            ),
          ),
        ),
      ],
    ),
  );

  Color _getBackgroundColor(BuildContext context) {
    switch (colorVariation) {
      case PJFeaturedCardColor.papaGreen:
        return context.pjColors.papaGreenBase;
      case PJFeaturedCardColor.doughie:
        return context.pjColors.doughieBase;
    }
  }

  Color? _getBorderColor(BuildContext context) {
    switch (colorVariation) {
      case PJFeaturedCardColor.papaGreen:
        return null;
      case PJFeaturedCardColor.doughie:
        return context.pjColors.papaGreenBase;
    }
  }

  Color _getTitleTextColor(BuildContext context) {
    switch (colorVariation) {
      case PJFeaturedCardColor.papaGreen:
        return context.pjColors.pepperonciniGreenBase;
      case PJFeaturedCardColor.doughie:
        return context.pjColors.papaGreenBase;
    }
  }

  Color _getDescriptionTextColor(BuildContext context) {
    switch (colorVariation) {
      case PJFeaturedCardColor.papaGreen:
        return context.pjColors.black50;
      case PJFeaturedCardColor.doughie:
        return context.pjColors.black900;
    }
  }

  Color _getIconColor(BuildContext context) {
    switch (colorVariation) {
      case PJFeaturedCardColor.papaGreen:
        return context.pjColors.papaGreenBase;
      case PJFeaturedCardColor.doughie:
        return context.pjColors.doughieBase;
    }
  }
}

enum PJFeaturedCardColor { papaGreen, doughie }
