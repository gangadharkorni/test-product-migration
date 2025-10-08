import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJHeroCard extends StatelessWidget {
  const PJHeroCard({
    required this.imageUrl,
    required this.label,
    required this.title,
    required this.onTap,
    required this.tagColor,
    this.price,
    this.subTitle,
    this.renderSkeleton = false,
    this.width = 280,
    super.key,
  });

  final String imageUrl;
  final String? label;
  final String title;
  final String? subTitle;
  final String? price;
  final void Function() onTap;
  final PJTagColor tagColor;
  final bool renderSkeleton;
  final double? width;

  @override
  Widget build(BuildContext context) => PJBounceable(
    onTap: onTap,
    child: Center(
      child: ClipRRect(
        borderRadius: BorderRadius.all(PJRadius.s.value),
        child: SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                alignment: Alignment.topLeft,
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: width,
                    color: context.pjColors.papaGreenBase,
                    padding: EdgeInsets.all(PJPaddingValue.s.value),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (label case final label?) PJTag(label, color: tagColor),
                        PJGap.xxs(),
                        Row(
                          children: [
                            Expanded(
                              child: PJPappaSansText.h3(
                                title.toUpperCase(),
                                color: context.pjColors.pepperonciniGreenBase,
                                fontWeight: FontWeight.w500,
                                maxLines: 2,
                              ),
                            ),
                            PJGap.xs(),
                            if (price case final price?) PJOutlineText(PJMonetaryUtils.getValueWithCurrency(price)),
                          ],
                        ),
                        if (subTitle case final subTitle?)
                          PJSarabunText.bodyCopyLarge(subTitle, color: context.pjColors.black100, fontWeight: PJSarabunFontWeight.bold),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -(PJAddButtonDimensions.large.height / 2),
                    right: 0,
                    child: renderSkeleton
                        ? const SizedBox.shrink()
                        : PJAddButton.pepperoncini(onPressed: onTap, buttonDimensions: PJAddButtonDimensions.large),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
