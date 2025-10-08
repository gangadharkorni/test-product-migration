import 'package:papa_johns/app/core/utils/pj_date_time_utils.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';
import 'package:papa_johns/app/presentation/general/pj_constants.dart';

abstract class PJValidatorsUtils {
  static bool isEmailValid(String? email) {
    if (email == null) {
      return false;
    }
    return RegExp(validEmailRegExp).firstMatch(email)?[0] == email;
  }

  static bool isPasswordValid(String? password) {
    if (password == null || password.trim().isEmpty) {
      return false;
    }

    return RegExp(passwordRegExp).hasMatch(password);
  }

  static String? emailValidator(String? email, {required String errorMessage}) => isEmailValid(email) ? null : errorMessage;

  static String? passwordValidator(String? password, {required String errorMessage}) => isPasswordValid(password) ? null : errorMessage;

  static String? matchingPasswordsValidator(
    String? password,
    String? passwordConfirmation, {
    required String errorMessage,
    required String matchingErrorMessage,
  }) {
    if (!isPasswordValid(passwordConfirmation)) {
      return errorMessage;
    }
    if (password != passwordConfirmation) {
      return matchingErrorMessage;
    }
    return null;
  }

  static bool isPhoneNumberValid(String? phoneNumber) {
    if (phoneNumber == null) {
      return false;
    }
    final hasAllDigits = PJMaskUtils.getPhoneMask(initialValue: phoneNumber).isFill();
    if (!hasAllDigits) {
      return false;
    }
    return true;
  }

  static String? phoneValidator(String? phoneNumber, {required String errorMessage}) =>
      isPhoneNumberValid(phoneNumber) ? null : errorMessage;

  static bool isCreditCardValid(String? creditCardNumber) =>
      PJConstants.supportedCardLengths.any((length) => creditCardNumber?.length == length);

  static bool isExpiryValid(String? expiryDate) {
    if (expiryDate == null) {
      return false;
    }

    final expiryMask = PJMaskUtils.getExpirationDateMask(initialValue: expiryDate);
    if (!expiryMask.isFill()) {
      return false;
    }

    final parts = expiryDate.split('/');
    final month = int.parse(parts[0]);
    final year = int.parse('${PJDateTimeUtils.getCenturyPrefix()}${parts[1]}');

    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;

    if (year < currentYear || month > 12 || month < 1 || (year == currentYear && month < currentMonth)) {
      return false;
    }

    return true;
  }

  static String? expiryValidator(String? expiryDate, {required String errorMessage}) => isExpiryValid(expiryDate) ? null : errorMessage;

  static bool isCvvValid(String? cvv, {required int maxLength}) {
    if (cvv == null) {
      return false;
    }
    final cvvLength = cvv.removeBlankSpaces.length;
    final isLengthValid = cvvLength == maxLength;
    final isDigitsOnly = RegExp(onlyDigitsRegExp).hasMatch(cvv);
    return isLengthValid && isDigitsOnly;
  }

  static bool isPostalCodeValid({required Country country, required String? postalCode}) {
    if (!postalCode.isNotNullNorEmpty) {
      return false;
    }
    final cleanedCode = postalCode.removeBlankSpaces;
    return RegExp(country.zipCodeRegex).hasMatch(cleanedCode);
  }

  static bool isPostalCodeValidForSupportedCountries({required String? postalCode}) {
    if (!postalCode.isNotNullNorEmpty) {
      return false;
    }
    final postalCodeWithoutSpaces = postalCode.removeBlankSpaces;
    final validations = Country.values.map((country) => RegExp(country.zipCodeRegex).hasMatch(postalCodeWithoutSpaces)).toList();
    return validations.firstWhere((validation) => validation, orElse: () => false);
  }

  static String? postalCodeValidator({required Country country, required String? postalCode, required String errorMessage}) =>
      isPostalCodeValid(country: country, postalCode: postalCode) ? null : errorMessage;

  static String? requiredFieldValidator(String? value, {required String errorMessage}) => value.isNotNullNorEmpty ? null : errorMessage;

  static String? cvvValidator(String? cvv, {required String errorMessage, required int maxLength}) =>
      isCvvValid(cvv, maxLength: maxLength) ? null : errorMessage;

  static bool isAlphabeticOnlyValid(String? text) {
    if (text case final text?) {
      return RegExp(alphabeticRegExp).hasMatch(text);
    }
    return false;
  }

  static String? alphabeticOnlyValidator(String? text, {String errorMessage = ''}) => isAlphabeticOnlyValid(text) ? null : errorMessage;
}
