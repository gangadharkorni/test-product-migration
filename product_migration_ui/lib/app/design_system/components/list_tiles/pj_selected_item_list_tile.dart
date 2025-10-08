import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/general/pj_vertical_divider.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJSelectedItemListTile extends StatefulWidget {
  const PJSelectedItemListTile({
    required this.image,
    required this.title,
    required this.canReplaceProduct,
    required this.onPressed,
    this.shouldShowActionButtons = false,
    this.onRemovePressed,
    this.onReplacePressed,
    this.regularPrice,
    this.discountPrice,
    this.strikeTroughPrice,
    this.details,
    super.key,
  });

  final String image;
  final String title;
  final bool canReplaceProduct;
  final bool shouldShowActionButtons;
  final String? regularPrice;
  final String? discountPrice;
  final String? strikeTroughPrice;
  final Widget? details;
  final void Function() onPressed;
  final void Function()? onRemovePressed;
  final void Function()? onReplacePressed;

  @override
  State<PJSelectedItemListTile> createState() => _PJSelectedItemListTileState();
}

class _PJSelectedItemListTileState extends State<PJSelectedItemListTile> {
  bool _isShowingDetails = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        constraints: const BoxConstraints(minHeight: 70),
        padding: EdgeInsets.fromLTRB(PJPaddingValue.xs.value, PJPaddingValue.xs.value, 0, PJPaddingValue.xs.value),
        decoration: BoxDecoration(
          border: Border.all(color: context.pjColors.papaGreenBase),
          borderRadius: BorderRadius.all(PJRadius.xs.value),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(PJUiConstants.dealBuilderThumbSize)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(PJUiConstants.dealBuilderThumbSize),
                  ),
                ),
                PJGap.xxs(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PJSarabunText.bodyCopyLarge(widget.title, fontWeight: PJSarabunFontWeight.bold),
                      if (widget.shouldShowActionButtons) ...[
                        PJGap.xs(),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: PJPaddingValue.xxs.value,
                          children: [
                            PJLink.small(
                              _isShowingDetails ? l10n.hideDetails : l10n.viewDetails,
                              color: PJLinkColor.blue,
                              decoration: PJLinkTextDecoration.normal,
                              onPressed: () {
                                setState(() {
                                  _isShowingDetails = !_isShowingDetails;
                                });
                              },
                            ),
                            SizedBox(
                              height: PJUiConstants.dealBuilderLinksDividerHeight,
                              child: PJVerticalDivider(color: context.pjColors.black300),
                            ),
                            if (widget.canReplaceProduct)
                              PJLink.small(
                                l10n.replace,
                                color: PJLinkColor.blue,
                                decoration: PJLinkTextDecoration.normal,
                                onPressed: widget.onReplacePressed,
                              )
                            else
                              PJLink.small(
                                l10n.remove,
                                color: PJLinkColor.blue,
                                decoration: PJLinkTextDecoration.normal,
                                onPressed: widget.onRemovePressed,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                PJGap.xxs(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.discountPrice != null)
                      PJSarabunText.bodyCopyLarge(
                        PJMonetaryUtils.getValueWithCurrency(widget.discountPrice!),
                        color: context.pjColors.papaGreenBase,
                        fontWeight: PJSarabunFontWeight.bold,
                      ),
                    if (widget.regularPrice != null)
                      PJSarabunText.bodyCopyLarge(PJMonetaryUtils.getValueWithCurrency(widget.regularPrice!)),
                    if (widget.strikeTroughPrice != null)
                      PJSarabunText.legalese(
                        PJMonetaryUtils.getValueWithCurrency(widget.strikeTroughPrice!),
                        textDecoration: TextDecoration.lineThrough,
                      ),
                  ],
                ),
                const PJIcon(PJAssetIcon.chevronRight, iconSize: PJIconSize.xxxl),
              ],
            ),
            if (widget.details case final details? when _isShowingDetails)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox.square(dimension: PJUiConstants.dealBuilderThumbSize),
                  PJGap.xxs(),
                  Expanded(child: details),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
