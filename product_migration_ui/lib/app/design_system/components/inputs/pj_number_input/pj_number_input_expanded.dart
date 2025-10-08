import 'package:flutter/widgets.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_number_input/pj_number_input.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJNumberInputExpanded extends StatefulWidget {
  const PJNumberInputExpanded({
    required this.initialQuantity,
    required this.maximumQuantity,
    required this.quantityText,
    required this.outOfLimitText,
    required this.onQuantityChanged,
    required this.colorVariation,
    super.key,
  });

  final int initialQuantity;
  final int maximumQuantity;
  final String quantityText;
  final String? outOfLimitText;
  final Function(int num)? onQuantityChanged;
  final PJNumberInputColor colorVariation;

  @override
  State<PJNumberInputExpanded> createState() => _PJNumberInputExpandedState();
}

class _PJNumberInputExpandedState extends State<PJNumberInputExpanded> {
  late int quantity;

  @override
  void initState() {
    quantity = widget.initialQuantity;
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      DecoratedBox(
        decoration: BoxDecoration(
          color: _getBackgroundColor(context),
          borderRadius: BorderRadius.circular(24),
          border: (widget.colorVariation == PJNumberInputColor.white)
              ? Border.all(color: _getBorderColor(context), width: PJBorderWidth.s.value)
              : null,
        ),
        child: Padding(
          padding: EdgeInsets.all(PJPaddingValue.xxs.value),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  if (widget.onQuantityChanged != null) {
                    if (quantity <= 1) {
                      widget.onQuantityChanged?.call(0);
                    } else {
                      setState(() {
                        quantity--;
                        widget.onQuantityChanged?.call(quantity);
                      });
                    }
                  }
                },
                child: PJIcon(
                  (quantity <= 1) ? PJAssetIcon.trashCan : PJAssetIcon.pjMinus,
                  iconSize: PJIconSize.s,
                  color: _getTextAndLeftIconColor(context),
                ),
              ),
              PJGap.xxs(),
              PJSarabunText.bodyCopyDefault(
                '$quantity ${widget.quantityText}',
                fontWeight: PJSarabunFontWeight.bold,
                color: _getTextAndLeftIconColor(context),
              ),
              PJGap.xxs(),
              GestureDetector(
                onTap: () {
                  if (quantity < widget.maximumQuantity && widget.onQuantityChanged != null) {
                    setState(() {
                      quantity++;
                      widget.onQuantityChanged?.call(quantity);
                    });
                  }
                },
                child: PJIcon(PJAssetIcon.pjPlus, iconSize: PJIconSize.s, color: _getPlusIconColor(context)),
              ),
            ],
          ),
        ),
      ),
      if (quantity == widget.maximumQuantity && widget.onQuantityChanged != null && widget.outOfLimitText != null) ...[
        PJGap.xxxs(),
        PJSarabunText.bodyCopyDefault(widget.outOfLimitText!, color: context.pjColors.redBase),
      ],
    ],
  );

  Color _getBackgroundColor(BuildContext context) {
    if (widget.colorVariation == PJNumberInputColor.papaGreen) {
      if (widget.onQuantityChanged == null) {
        return context.pjColors.black300;
      }
      if (quantity == widget.maximumQuantity) {
        return context.pjColors.redBase;
      }
      return context.pjColors.papaGreenBase;
    }
    if (widget.onQuantityChanged == null) {
      return context.pjColors.black50;
    }
    if (quantity == widget.maximumQuantity) {
      return context.pjColors.red50;
    }
    return context.pjColors.black50;
  }

  Color _getPlusIconColor(BuildContext context) {
    if (widget.colorVariation == PJNumberInputColor.papaGreen) {
      if (quantity == widget.maximumQuantity && widget.onQuantityChanged != null) {
        return context.pjColors.red700;
      }
      return context.pjColors.black50;
    }
    if (widget.onQuantityChanged == null) {
      return context.pjColors.black300;
    }
    if (quantity == widget.maximumQuantity) {
      return context.pjColors.red600;
    }
    return context.pjColors.black900;
  }

  Color _getBorderColor(BuildContext context) {
    if (widget.onQuantityChanged == null) {
      return context.pjColors.black300;
    }
    if (quantity == widget.maximumQuantity) {
      return context.pjColors.redBase;
    }
    return context.pjColors.black300;
  }

  Color _getTextAndLeftIconColor(BuildContext context) {
    if (widget.colorVariation == PJNumberInputColor.papaGreen) {
      return context.pjColors.black50;
    }
    if (widget.onQuantityChanged == null) {
      return context.pjColors.black300;
    }
    if (quantity == widget.maximumQuantity) {
      return context.pjColors.redBase;
    }
    return context.pjColors.black900;
  }
}
