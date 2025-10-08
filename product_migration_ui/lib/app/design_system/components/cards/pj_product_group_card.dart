import 'package:flutter/material.dart' hide Size;
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJProductGroupCard extends StatelessWidget {
  const PJProductGroupCard({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.regularMenuPrice,
    required this.size,
    required this.serving,
    required this.calories,
    this.onPlusIconTap,
    this.tag,
    this.shouldShowOnlyRegularMenuPrice = false,
    super.key,
  });

  final String name;
  final String imageUrl;
  final String price;
  final String? regularMenuPrice;
  final String? size;
  final String? tag;
  final String? serving;
  final int? calories;
  final bool shouldShowOnlyRegularMenuPrice;
  final VoidCallback? onPlusIconTap;

  @override
  Widget build(BuildContext context) => PJCard(
    backgroundColor: context.pjColors.black50,
    child: SizedBox(
      height: PJUiConstants.productGroupCardHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                top: PJPaddingValue.xxs.value,
                bottom: PJPaddingValue.xs.value,
                left: PJPaddingValue.xs.value,
                right: PJPaddingValue.xxs.value,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PJGap.xxxs(),
                            if (tag case final tag? when tag.isNotEmpty) ...[PJTag(tag, color: PJTagColor.red), PJGap.xxxs()],
                            PJSarabunText.h4(
                              name,
                              fontWeight: PJSarabunFontWeight.bold,
                              color: context.pjColors.black900,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: onPlusIconTap,
                        child: const PJIcon(PJAssetIcon.cardPlus, iconSize: PJIconSize.xl),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (_hasOnlyPriceToShow) ...[
                    PJSarabunText.bodyCopyDefault(
                      PJMonetaryUtils.getValueWithCurrency(price),
                      color: context.pjColors.black900,
                      textDecoration: shouldShowOnlyRegularMenuPrice ? TextDecoration.lineThrough : null,
                    ),
                  ] else ...[
                    PJRichText(spans: _productGroupDetails(context)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  bool get _hasOnlyPriceToShow {
    final isPriceWithoutDiscountInvalid = regularMenuPrice == null || regularMenuPrice == price;
    return isPriceWithoutDiscountInvalid && size == null && calories == null && serving == null;
  }

  List<PJSpan> _productGroupDetails(BuildContext context) {
    final textStyle = PJTextStyle.sarabunBodyCopyDefault(color: context.pjColors.black900);
    final textStyleWithLineThrough = PJTextStyle.sarabunBodyCopyDefault(
      color: context.pjColors.black900,
      decoration: TextDecoration.lineThrough,
    );
    return [
      if (shouldShowOnlyRegularMenuPrice)
        PJSpan(PJMonetaryUtils.getValueWithCurrency(regularMenuPrice ?? price), style: textStyleWithLineThrough)
      else ...[
        PJSpan(PJMonetaryUtils.getValueWithCurrency(price), style: textStyle),
        if (regularMenuPrice != null && price != regularMenuPrice) ...[
          PJSpan(' ', style: textStyle),
          PJSpan(PJMonetaryUtils.getValueWithCurrency(regularMenuPrice!), style: textStyleWithLineThrough),
        ],
      ],
      if (size != null) PJSpan(' ($size)', style: textStyle),
      if (calories != null) PJSpan(' $calories ${context.l10n.cal}', style: textStyle),
      if (serving.isNotNullNorEmpty) PJSpan(' $serving', style: textStyle),
    ];
  }
}
