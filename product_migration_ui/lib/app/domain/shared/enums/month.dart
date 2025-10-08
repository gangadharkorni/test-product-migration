import 'package:flutter/widgets.dart';
import 'package:papa_johns/l10n/l10n.dart';

enum Month {
  january(1),
  february(2),
  march(3),
  april(4),
  may(5),
  june(6),
  july(7),
  august(8),
  september(9),
  october(10),
  november(11),
  december(12);

  const Month(this.number);
  final int number;

  String getL10nMonthName(BuildContext context) {
    final l10n = context.l10n;
    switch (this) {
      case Month.january:
        return l10n.january;
      case Month.february:
        return l10n.february;
      case Month.march:
        return l10n.march;
      case Month.april:
        return l10n.april;
      case Month.may:
        return l10n.may;
      case Month.june:
        return l10n.june;
      case Month.july:
        return l10n.july;
      case Month.august:
        return l10n.august;
      case Month.september:
        return l10n.september;
      case Month.october:
        return l10n.october;
      case Month.november:
        return l10n.november;
      case Month.december:
        return l10n.december;
    }
  }

  static String getMonthNameByNumber(int month, BuildContext context) {
    final l10n = context.l10n;
    switch (month) {
      case 1:
        return l10n.january;
      case 2:
        return l10n.february;
      case 3:
        return l10n.march;
      case 4:
        return l10n.april;
      case 5:
        return l10n.may;
      case 6:
        return l10n.june;
      case 7:
        return l10n.july;
      case 8:
        return l10n.august;
      case 9:
        return l10n.september;
      case 10:
        return l10n.october;
      case 11:
        return l10n.november;
      case 12:
        return l10n.december;
      default:
        return '';
    }
  }

  static Month? getMonthByNumber(int month) {
    switch (month) {
      case 1:
        return Month.january;
      case 2:
        return Month.february;
      case 3:
        return Month.march;
      case 4:
        return Month.april;
      case 5:
        return Month.may;
      case 6:
        return Month.june;
      case 7:
        return Month.july;
      case 8:
        return Month.august;
      case 9:
        return Month.september;
      case 10:
        return Month.october;
      case 11:
        return Month.november;
      case 12:
        return Month.december;
    }
    return null;
  }
}
