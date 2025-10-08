import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_card_utils.dart';
import 'package:papa_johns/app/core/utils/pj_validators_utils.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJCardForm extends StatelessWidget {
  const PJCardForm({
    required this.cardNumber,
    required this.cardHolder,
    required this.monthYearExpiration,
    required this.cvv,
    required this.postalCode,
    required this.onCardNumberChanged,
    required this.onCardHolderChanged,
    required this.onMonthYearExpirationChanged,
    required this.onCvvChanged,
    required this.onPostalCodeChanged,
    super.key,
  });

  final String? cardNumber;
  final String? cardHolder;
  final String? monthYearExpiration;
  final String? cvv;
  final String? postalCode;
  final void Function(String?) onCardNumberChanged;
  final void Function(String?) onCardHolderChanged;
  final void Function(String?) onMonthYearExpirationChanged;
  final void Function(String?) onCvvChanged;
  final void Function(String?) onPostalCodeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PJGap.s(),
          PJGap.xxs(),
          PJTextField(
            label: l10n.nameOnCard,
            initialValue: cardHolder,
            onChanged: onCardHolderChanged,
            validator: (cardHolder) => PJValidatorsUtils.requiredFieldValidator(cardHolder, errorMessage: l10n.requiredField),
          ),
          PJGap.xxs(),
          PJZipCodeTextField(initialValue: postalCode, onChanged: onPostalCodeChanged),
        ],
      ),
    );
  }
}
