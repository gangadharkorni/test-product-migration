import 'package:fancy_credit_card_input/fancy_credit_card_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJCreditCardInput extends StatelessWidget {
  const PJCreditCardInput({
    required this.expiryValidator,
    required this.cardNumberValidator,
    required this.supportedCardLengths,
    this.onFormCompleted,
    this.onChangedCardNumber,
    this.onChangedExpiryDate,
    this.onChangedCvv,
    this.label,
    this.cardNumberHint,
    this.expiryHint,
    this.cvvHint,
    super.key,
  });

  final String? Function(String?) expiryValidator;
  final String? Function(String?) cardNumberValidator;
  final List<int> supportedCardLengths;
  final void Function(CardData?)? onFormCompleted;
  final ValueChanged<String>? onChangedCardNumber;
  final ValueChanged<String>? onChangedExpiryDate;
  final ValueChanged<String>? onChangedCvv;
  final String? label;
  final String? cardNumberHint;
  final String? expiryHint;
  final String? cvvHint;

  @override
  Widget build(BuildContext context) => FancyCreditCardInput(
    onFormCompleted: onFormCompleted,
    cardNumberFlex: 8,
    expiryFlex: 3,
    cvvFlex: 2,
    cardNumberBuilder: (brand, cardLastFourDigits) => Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: SvgPicture.asset(brand.logoAsset, height: 24, fit: BoxFit.scaleDown, package: 'fancy_credit_card_input'),
        ),
        PJSarabunText.bodyCopyDefault('•••• $cardLastFourDigits'),
        PJGap.xs(),
      ],
    ),
    decorationBuilder: (hasFocus, hasError) => BoxDecoration(
      color: hasError ? const Color(0xFFF8E9E9) : null,
      borderRadius: BorderRadius.all(PJRadius.xxs.value),
      border: Border.all(color: _getBorderColor(context, hasFocus, hasError)),
    ),
    hintTextStyle: TextStyle(
      fontSize: PJTextSize.bodyCopyDefault.size,
      height: PJTextSize.bodyCopyDefault.lineHeight,
      fontFamily: PJFont.sarabun.fontFamily,
      fontWeight: PJSarabunFontWeight.regular.weight,
    ),
    supportedCardLengths: supportedCardLengths,
    cardNumberHint: cardNumberHint,
    expiryHint: expiryHint,
    onChangedCardNumber: onChangedCardNumber,
    onChangedExpiryDate: onChangedExpiryDate,
    onChangedCvv: onChangedCvv,
    cvvHint: cvvHint,
    expiryValidator: expiryValidator,
    cardNumberValidator: cardNumberValidator,
    cvvMask: '####',
    labelBuilder: label != null
        ? (hasError) => Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: PJSarabunText.bodyCopyDefault(
                  label!,
                  color: hasError ? context.pjColors.redBase : null,
                  fontWeight: hasError ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
                ),
              ),
              PJGap.xxs(),
            ],
          )
        : null,
    errorBuilder: (errorMessage) => Column(
      children: [
        PJGap.xxs(),
        Align(
          alignment: Alignment.centerLeft,
          child: PJSarabunText.bodyCopySmall(errorMessage, color: context.pjColors.redBase),
        ),
      ],
    ),
  );

  Color _getBorderColor(BuildContext context, bool hasFocus, bool hasError) {
    if (hasError) {
      return context.pjColors.redBase;
    }

    if (hasFocus) {
      return context.pjColors.papaGreenBase;
    }

    return context.pjColors.black300;
  }
}
