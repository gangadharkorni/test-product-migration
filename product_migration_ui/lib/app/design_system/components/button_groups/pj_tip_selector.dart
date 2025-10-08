import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTip extends Equatable {
  const PJTip({required this.percentage, required this.amount, required this.isCustom});

  final int percentage;
  final double amount;
  final bool isCustom;

  @override
  List<Object?> get props => [percentage, amount, isCustom];
}

class PJTipSelector extends StatefulWidget {
  const PJTipSelector({
    required this.tips,
    required this.customLabel,
    required this.applyLabel,
    required this.onChangedTip,
    required this.onApplyCustomTip,
    super.key,
  });

  final List<PJTip> tips;
  final String customLabel;
  final String applyLabel;
  final void Function(PJTip) onChangedTip;
  final void Function(String) onApplyCustomTip;

  @override
  State<PJTipSelector> createState() => _PJTipSelectorState();
}

class _PJTipSelectorState extends State<PJTipSelector> {
  PJTip? selectedTip;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        padding: EdgeInsets.all(PJPaddingValue.xxs.value),
        decoration: BoxDecoration(color: context.pjColors.doughie100, borderRadius: BorderRadius.all(PJRadius.xs.value)),
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: widget.tips.map((tip) {
              final isSelected = selectedTip == tip;
              return GestureDetector(
                onTap: () {
                  widget.onChangedTip(tip);
                  setState(() => selectedTip = tip);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xxs.value, horizontal: PJPaddingValue.xs.value),
                  margin: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxxs.value),
                  decoration: BoxDecoration(
                    color: isSelected ? context.pjColors.papaGreenBase : Colors.transparent,
                    borderRadius: BorderRadius.all(PJRadius.xs.value),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (tip.isCustom) const Spacer(),
                      PJSarabunText.bodyCopyDefault(
                        tip.isCustom ? widget.customLabel : '${tip.percentage}%',
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: isSelected ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
                      ),
                      if (!tip.isCustom)
                        PJSarabunText.bodyCopyDefault(
                          '\$${tip.amount.toStringAsFixed(2)}',
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: isSelected ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
                        )
                      else
                        const Spacer(),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
      if (selectedTip?.isCustom ?? false)
        Padding(
          padding: EdgeInsets.all(PJPaddingValue.s.value),
          child: PJInputGroup(
            buttonText: widget.applyLabel,
            onButtonPressed: (value) => widget.onApplyCustomTip(value.removedMonetarySymbol),
            formatter: PJMaskUtils.getCurrencyFormatter(),
          ),
        ),
    ],
  );
}
