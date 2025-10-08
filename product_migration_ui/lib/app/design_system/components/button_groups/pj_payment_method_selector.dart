import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

enum PJPaymentMethodOption {
  creditCard,
  googlePay,
  applePay,
  visaCheckout,
  venmo,
  payPal;

  PJAssetIcon get icon => switch (this) {
    PJPaymentMethodOption.creditCard => PJAssetIcon.creditCardPayment,
    PJPaymentMethodOption.googlePay => PJAssetIcon.googlePay,
    PJPaymentMethodOption.applePay => PJAssetIcon.applePay,
    PJPaymentMethodOption.visaCheckout => PJAssetIcon.visaCheckoutLogo,
    PJPaymentMethodOption.venmo => PJAssetIcon.venmo,
    PJPaymentMethodOption.payPal => PJAssetIcon.paypal,
  };
}

class PJPaymentMethodSelector extends StatefulWidget {
  const PJPaymentMethodSelector({required this.paymentMethodsOptions, required this.onChangedPaymentMethodOption, super.key});

  final List<PJPaymentMethodOption> paymentMethodsOptions;
  final void Function(PJPaymentMethodOption) onChangedPaymentMethodOption;

  @override
  State<PJPaymentMethodSelector> createState() => _PJPaymentMethodSelectorState();
}

class _PJPaymentMethodSelectorState extends State<PJPaymentMethodSelector> {
  PJPaymentMethodOption? selectedPaymentMethodOption;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        padding: EdgeInsets.all(PJPaddingValue.xxs.value),
        decoration: BoxDecoration(color: context.pjColors.doughie100, borderRadius: BorderRadius.all(PJRadius.xs.value)),
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: widget.paymentMethodsOptions.map((paymentMethodOption) {
              final isSelected = selectedPaymentMethodOption == paymentMethodOption;
              return GestureDetector(
                onTap: () {
                  widget.onChangedPaymentMethodOption(paymentMethodOption);
                  setState(() => selectedPaymentMethodOption = paymentMethodOption);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    vertical: PJPaddingValue.xxs.value,
                    horizontal: isSelected ? PJPaddingValue.xs.value : PJPaddingValue.xxs.value,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? context.pjColors.black50 : Colors.transparent,
                    borderRadius: BorderRadius.all(PJRadius.xs.value),
                    border: Border.all(color: isSelected ? context.pjColors.black300 : Colors.transparent),
                  ),
                  child: PJIcon(paymentMethodOption.icon, iconSize: PJIconSize.m, fit: BoxFit.scaleDown),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );
}
