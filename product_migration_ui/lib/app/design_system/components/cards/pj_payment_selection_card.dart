import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJPaymentSelectionCard extends StatelessWidget {
  const PJPaymentSelectionCard({required this.isPayingWithCash, required this.onChangePayWithCash, super.key});

  final bool isPayingWithCash;
  final ValueChanged<bool>? onChangePayWithCash;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJCard(
      child: Padding(
        padding: EdgeInsets.all(PJPaddingValue.xxxs.value),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PJPappaSansText.h3(l10n.selectPayment.toUpperCase()),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PJLink.medium(
                      l10n.payWithCash,
                      onPressed: onChangePayWithCash == null ? null : () => onChangePayWithCash!(!isPayingWithCash),
                      color: PJLinkColor.blue,
                      decoration: PJLinkTextDecoration.normal,
                    ),
                    PJSwitch(isSelected: isPayingWithCash, onChanged: onChangePayWithCash),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
