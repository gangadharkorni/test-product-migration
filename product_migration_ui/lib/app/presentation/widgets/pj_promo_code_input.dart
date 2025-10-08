import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJPromoCodeInput extends StatelessWidget {
  const PJPromoCodeInput({required this.onConfirmPromoCode, super.key});

  final Function(String) onConfirmPromoCode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJInputGroup(
      hint: l10n.promoCode,
      buttonText: l10n.apply,
      onButtonPressed: onConfirmPromoCode,
      maxLength: 20,
      formatter: FilteringTextInputFormatter.allow(RegExp(noSpecialCharactersRegExp)),
      clearOnButtonPress: true,
    );
  }
}
