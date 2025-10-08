import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_platform_utils.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';
import 'package:papa_johns/app/core/utils/pj_validators_utils.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJPhoneNumberTextField extends StatelessWidget {
  const PJPhoneNumberTextField({
    required this.label,
    super.key,
    this.initialValue,
    this.onChanged,
    this.enabled = true,
    this.maxLength,
    this.suffixIcon,
  });

  final String label;
  final String? initialValue;
  final void Function(String?)? onChanged;
  final bool enabled;
  final int? maxLength;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJMaskTextField(
      label: label,
      hint: hint,
      initialValue: initialValue == null ? null : PJMaskUtils.getFormattedPhone(initialValue!),
      onChanged: onChanged,
      keyboardType: TextInputType.phone,
      validator: (phoneNumber) => PJValidatorsUtils.phoneValidator(phoneNumber, errorMessage: l10n.invalidPhone),
      mask: PJMaskUtils.getPhoneMask(initialValue: initialValue),
      enabled: enabled,
    );
  }

  String get hint {
    final phoneMask = PJPlatformUtils.getCountry().maskPhoneNumber;
    return phoneMask.replaceAll(RegExp(phoneMaskRegExp), '0');
  }
}
