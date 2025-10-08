import 'package:clock/clock.dart';
import 'package:intl/intl.dart';
import 'package:papa_johns/app/domain/shared/enums/time_zone.dart';
import 'package:papa_johns/l10n/arb/app_localizations.dart';

abstract class PJDateTimeUtils {
  static String formatDate(DateTime date, {required String format, String? atLabel, String? todayLabel}) {
    final timeFormat = DateFormat('h:mm a');

    if (date.isToday && atLabel != null && todayLabel != null) {
      return '$todayLabel $atLabel ${timeFormat.format(date)}';
    }

    final dateFormat = DateFormat(format);
    return dateFormat.format(date);
  }

  static String getCenturyPrefix() => DateTime.now().year.toString().substring(0, 2);

  static String formatDateString(String dateString, {required String format, String? atLabel, String? todayLabel}) {
    final parsedDate = DateTime.parse(dateString);
    return formatDate(parsedDate, format: format, atLabel: atLabel, todayLabel: todayLabel);
  }

  static String formatOrderReadyTime(String orderReadyTimeString, {required AppLocalizations l10n}) => PJDateTimeUtils.formatDateString(
    orderReadyTimeString,
    format: "EEE MMM dd '${l10n.at}' h:mm a",
    atLabel: l10n.at,
    todayLabel: l10n.today,
  );

  static DateTime dateOnly(DateTime dateTime) => DateTime.utc(dateTime.year, dateTime.month, dateTime.day);

  static DateTime formatStringToDate(String dateString, {required String format}) {
    final formatter = DateFormat(format);
    return formatter.parse(dateString);
  }

  static String formatDateToShortYear(String date) {
    final parts = date.split('/');
    if (parts.length != 2) {
      return date;
    }
    final month = parts[0];
    final year = parts[1];
    if (year.length == 4) {
      return '$month/${year.substring(2)}';
    }
    return date;
  }

  static String formatFullYearToShortYear(String shortYear) => shortYear.substring(2);

  static String? formatShortYearToFullYear(String shortYear) {
    final parsedShortYear = int.tryParse(shortYear);
    if (parsedShortYear == null || parsedShortYear < 0 || parsedShortYear > 99) {
      return null;
    }
    final currentYear = DateTime.now().year;
    final currentCenturyBase = (currentYear ~/ 100) * 100;
    return (currentCenturyBase + parsedShortYear).toString();
  }

  static DateTime nowInStoreTimezone({required TimeZone timeZone, required bool isDaylightSavingTime}) {
    final now = clock.now();
    final timeZoneOffset = _getTimeZoneOffset(timeZone, isDaylightSavingTime);
    final timeInTheStoreTimeZone = now.toUtc().add(timeZoneOffset);
    return DateTime.utc(
      now.year,
      now.month,
      now.day,
      timeInTheStoreTimeZone.hour,
      timeInTheStoreTimeZone.minute,
      timeInTheStoreTimeZone.second,
    );
  }

  static Duration _getTimeZoneOffset(TimeZone timeZone, bool isDaylightSavingTime) =>
      Duration(hours: isDaylightSavingTime ? timeZone.dayLightHourOffset : timeZone.standardHourOffset);

  static Duration getDateDifferenceFromNow(DateTime date) {
    final now = clock.now();
    return date.difference(now);
  }
}

extension DateTimeExt on DateTime {
  bool get isAM => hour < 12;
  bool get isPM => !isAM;
  bool get isToday {
    final now = clock.now();
    return year == now.year && month == now.month && day == now.day;
  }
}
