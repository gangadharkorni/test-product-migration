import 'package:intl/intl.dart';
import 'package:papa_johns/app/core/utils/pj_platform_utils.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';

abstract class PJMonetaryUtils {
  static String getCurrencySymbol() {
    final country = PJPlatformUtils.getCountry();
    return country.currencySymbol;
  }

  static NumberFormat _numberFormat(int decimalDigits) => NumberFormat.currency(decimalDigits: decimalDigits, symbol: getCurrencySymbol());

  static String getValueWithCurrency(String value) => formatStringToMonetaryValue(value);

  static String getMonetaryValueWithSign(num? value, {int decimalDigits = 2}) {
    if (value == null) {
      return '';
    }

    final sign = value > 0 ? '+' : '';
    return '$sign${getMonetaryValue(value)}';
  }

  static String getMonetaryValue(num? value, {int decimalDigits = 2}) {
    if (value == null) {
      return '';
    }
    return _numberFormat(decimalDigits).format(value);
  }

  static double parseValue(num value, {int decimalDigits = 2}) => double.parse(value.toStringAsFixed(decimalDigits));

  static String formatStringToMonetaryValue(String value) {
    final numValue = num.tryParse(value);
    if (numValue == null) {
      return '';
    }
    return getMonetaryValue(numValue);
  }

  static bool isFirstPriceLowerThanSecond(String firstPrice, String secondPrice) {
    final firstPriceValue = num.tryParse(firstPrice) ?? 0;
    final secondPriceValue = num.tryParse(secondPrice) ?? 0;
    if (firstPriceValue == 0 || secondPriceValue == 0) {
      return false;
    }
    return firstPriceValue < secondPriceValue;
  }

  static String getCurrencyOrText(String value) {
    final hasMonetaryValue = RegExp(monetaryValueRegExp).hasMatch(value.trim());
    if (hasMonetaryValue) {
      return getValueWithCurrency(value);
    }
    return value;
  }
}
