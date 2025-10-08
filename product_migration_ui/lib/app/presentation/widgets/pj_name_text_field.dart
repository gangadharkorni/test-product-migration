import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_validators_utils.dart';
import 'package:papa_johns/app/design_system/components/text_fields/pj_text_field.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJNameTextField extends StatelessWidget {
  const PJNameTextField({
    required this.label,
    super.key,
    this.initialValue,
    this.requiredFieldErrorMessage,
    this.onChanged,
    this.textInputAction,
  });

  final String label;
  final String? initialValue;
  final String? requiredFieldErrorMessage;
  final void Function(String?)? onChanged;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJTextField(
      label: label,
      initialValue: initialValue,
      onChanged: onChanged,
      validator: (firstName) =>
          PJValidatorsUtils.requiredFieldValidator(firstName, errorMessage: requiredFieldErrorMessage ?? l10n.requiredField) ??
          PJValidatorsUtils.alphabeticOnlyValidator(firstName, errorMessage: l10n.specialCharactersAndNumbersNotAllowed),
      keyboardType: TextInputType.name,
      textInputAction: textInputAction,
      maxLength: 25,
    );
  }
}
