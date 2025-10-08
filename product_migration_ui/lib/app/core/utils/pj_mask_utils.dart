import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:papa_johns/app/core/utils/pj_platform_utils.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';

abstract class PJMaskUtils {
  static MaskTextInputFormatter getPhoneMask({String? initialValue}) =>
      MaskTextInputFormatter(mask: PJPlatformUtils.getCountry().maskPhoneNumber, initialText: initialValue, filter: {...digitFilter});

  static String getFormattedPhone(String phoneNumber) => getPhoneMask(initialValue: phoneNumber).getMaskedText();

  static String getUnmaskedPhone(String phoneNumber) => getPhoneMask(initialValue: phoneNumber).getUnmaskedText();

  static MaskTextInputFormatter postalCodeCodeMask({required Country country, String? initialValue}) => MaskTextInputFormatter(
    initialText: initialValue,
    mask: country.zipCodeMask,
    filter: {
      ...switch (country) {
        Country.unitedStates => digitFilter,
        Country.canada => {...digitFilter, ...characterFilter},
      },
    },
  );

  static MaskTextInputFormatter getCreditCardMask({String? initialValue}) =>
      MaskTextInputFormatter(mask: '#### #### #### #### ###', initialText: initialValue, filter: digitFilter);

  static String getUnmaskedCreditCard(String creditCard) => getCreditCardMask(initialValue: creditCard).getUnmaskedText();

  static MaskTextInputFormatter getCvvMask({String? initialValue}) =>
      MaskTextInputFormatter(mask: '####', initialText: initialValue, filter: digitFilter);

  static MaskTextInputFormatter getExpirationDateMask({String? initialValue}) =>
      MaskTextInputFormatter(mask: '##/##', initialText: initialValue, filter: digitFilter);

  static TextInputFormatter getCurrencyFormatter() => TextInputFormatter.withFunction((oldValue, newValue) {
    final digitsOnly = newValue.text.replaceAll(RegExp(notNumericRegExp), '');

    if (digitsOnly.isEmpty) {
      return const TextEditingValue(selection: TextSelection.collapsed(offset: 0));
    }

    final cents = int.tryParse(digitsOnly);
    if (cents == null) {
      return const TextEditingValue(selection: TextSelection.collapsed(offset: 0));
    }
    final value = cents / 100;

    final formattedText = NumberFormat.currency(
      locale: PJPlatformUtils.localeName,
      symbol: PJPlatformUtils.getCountry().currencySymbol,
    ).format(value);

    final selectionIndex = formattedText.length - (newValue.text.length - newValue.selection.end);

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionIndex.clamp(0, formattedText.length)),
    );
  });

  static Map<String, RegExp> get digitFilter => {'#': RegExp(digitRegExp)};

  static Map<String, RegExp> get characterFilter => {'C': RegExp(alphabeticRegExp)};

  static String getUnmaskedPostalCode({required Country country, required String postalCode}) =>
      postalCodeCodeMask(country: country, initialValue: postalCode).getUnmaskedText();
}
