import 'package:flutter/widgets.dart';
import 'package:papa_johns/app/core/utils/pj_date_time_utils.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';

abstract class PJCardUtils {
  static String getLastFourDigits(String cardNumber) {
    if (cardNumber.isEmpty) {
      return '';
    }
    return cardNumber.substring(cardNumber.length - 4);
  }

  static String getShortExpirationDate({required String expirationMonth, required String expirationYear}) {
    if (expirationMonth.isEmpty || expirationYear.isEmpty) {
      return '';
    }
    return PJDateTimeUtils.formatDateToShortYear('$expirationMonth/$expirationYear');
  }

  @visibleForTesting
  static bool isLuhnValid(String? cardNumber) {
    if (!cardNumber.isNotNullNorEmpty) {
      return false;
    }
    final unmaskedCardNumber = PJMaskUtils.getUnmaskedCreditCard(cardNumber!);
    var sum = 0;
    var shouldDouble = false;
    for (var i = unmaskedCardNumber.length - 1; i >= 0; i--) {
      var digit = int.parse(unmaskedCardNumber[i]);
      if (shouldDouble) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }
      sum += digit;
      shouldDouble = !shouldDouble;
    }
    return sum % 10 == 0;
  }
}
