import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJAmountInformation extends StatelessWidget {
  const PJAmountInformation({
    this.totalBeforeDiscountsLabel,
    this.totalBeforeDiscounts,
    this.dealSavingsLabel,
    this.dealSavings,
    this.deliveryFeeLabel,
    this.deliveryFee,
    this.taxLabel,
    this.tax,
    this.tipLabel,
    this.tip,
    this.subtotalLabel,
    this.subtotal,
    this.orderTotalLabel,
    this.orderTotal,
    super.key,
  });

  final String? totalBeforeDiscountsLabel;
  final String? totalBeforeDiscounts;
  final String? dealSavingsLabel;
  final String? dealSavings;
  final String? deliveryFeeLabel;
  final String? deliveryFee;
  final String? taxLabel;
  final String? tax;
  final String? tipLabel;
  final String? tip;
  final String? subtotalLabel;
  final String? subtotal;
  final String? orderTotalLabel;
  final String? orderTotal;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (totalBeforeDiscountsLabel != null && totalBeforeDiscounts != null) ...[
        AmountInformationRow(
          child: TotalBeforeDiscounts(totalBeforeDiscountsLabel: totalBeforeDiscountsLabel!, totalBeforeDiscounts: totalBeforeDiscounts!),
        ),
        const PJDivider(),
      ],
      if (dealSavingsLabel != null && dealSavings != null)
        AmountInformationRow(
          child: DealSavings(dealSavingsLabel: dealSavingsLabel!, dealSavings: dealSavings!),
        ),
      if (deliveryFeeLabel != null && deliveryFee != null)
        AmountInformationRow(
          child: DeliveryFee(deliveryFeeLabel: deliveryFeeLabel!, deliveryFee: deliveryFee!),
        ),
      if (taxLabel != null && tax != null)
        AmountInformationRow(
          child: Tax(taxLabel: taxLabel!, tax: tax!),
        ),
      if (tipLabel != null && tip != null)
        AmountInformationRow(
          child: Tip(tipLabel: tipLabel!, tip: tip!),
        ),
      if (subtotalLabel != null && subtotal != null)
        AmountInformationRow(
          child: Subtotal(subtotalLabel: subtotalLabel!, subtotal: subtotal!),
        ),
      if (orderTotalLabel != null && orderTotal != null) ...[
        const PJDivider(),
        AmountInformationRow(
          child: OrderTotal(orderTotalLabel: orderTotalLabel!, orderTotal: orderTotal!),
        ),
      ],
    ],
  );
}

class AmountInformationRow extends StatelessWidget {
  const AmountInformationRow({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xxxs.value),
    child: child,
  );
}

class TotalBeforeDiscounts extends StatelessWidget {
  const TotalBeforeDiscounts({required this.totalBeforeDiscountsLabel, required this.totalBeforeDiscounts, super.key});

  final String totalBeforeDiscountsLabel;
  final String totalBeforeDiscounts;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [PJSarabunText.bodyCopyDefault(totalBeforeDiscountsLabel), PJSarabunText.bodyCopyDefault(totalBeforeDiscounts)],
  );
}

class DealSavings extends StatelessWidget {
  const DealSavings({required this.dealSavingsLabel, required this.dealSavings, super.key});

  final String dealSavingsLabel;
  final String dealSavings;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      PJSarabunText.bodyCopyDefault(dealSavingsLabel, color: context.pjColors.papaGreenBase, fontWeight: PJSarabunFontWeight.bold),
      PJSarabunText.bodyCopyDefault('-$dealSavings', color: context.pjColors.papaGreenBase, fontWeight: PJSarabunFontWeight.bold),
    ],
  );
}

class DeliveryFee extends StatelessWidget {
  const DeliveryFee({required this.deliveryFeeLabel, required this.deliveryFee, super.key});

  final String deliveryFeeLabel;
  final String deliveryFee;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [PJSarabunText.bodyCopyDefault(deliveryFeeLabel), PJSarabunText.bodyCopyDefault(deliveryFee)],
  );
}

class Tax extends StatelessWidget {
  const Tax({required this.taxLabel, required this.tax, super.key});

  final String taxLabel;
  final String tax;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [PJSarabunText.bodyCopyDefault(taxLabel), PJSarabunText.bodyCopyDefault(tax)],
  );
}

class Tip extends StatelessWidget {
  const Tip({required this.tipLabel, required this.tip, super.key});

  final String tipLabel;
  final String tip;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [PJSarabunText.bodyCopyDefault(tipLabel), PJSarabunText.bodyCopyDefault(tip)],
  );
}

class Subtotal extends StatelessWidget {
  const Subtotal({required this.subtotalLabel, required this.subtotal, super.key});

  final String subtotalLabel;
  final String subtotal;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [PJSarabunText.bodyCopyDefault(subtotalLabel), PJSarabunText.bodyCopyDefault(subtotal)],
  );
}

class OrderTotal extends StatelessWidget {
  const OrderTotal({required this.orderTotalLabel, required this.orderTotal, super.key});

  final String orderTotalLabel;
  final String orderTotal;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      PJSarabunText.bodyCopyDefault(orderTotalLabel, fontWeight: PJSarabunFontWeight.bold),
      PJSarabunText.bodyCopyDefault(orderTotal, fontWeight: PJSarabunFontWeight.bold),
    ],
  );
}
