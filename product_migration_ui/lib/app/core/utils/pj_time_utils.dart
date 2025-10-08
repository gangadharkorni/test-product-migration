import 'package:intl/intl.dart';

abstract class PJTimeUtils {
  static DateTime parseStringToDateTime(String formattedTimeString) {
    final parts = formattedTimeString.split(':');
    final hours = int.parse(parts[0]);
    final minutes = int.parse(parts[1]);
    return DateTime.now().copyWith(hour: hours, minute: minutes);
  }

  static String openingAndClosingHoursFormatted({required DateTime openTime, required DateTime closeTime}) {
    final dateFormatter = DateFormat('hh:mma');
    final openHour = dateFormatter.format(openTime);
    final closeHour = dateFormatter.format(closeTime);
    return '$openHour-$closeHour'.toLowerCase();
  }

  static bool isToday(DateTime date) {
    final today = DateTime.now();
    final startOfToday = today.copyWith(hour: 0, minute: 0, second: 0);
    final endOfToday = today.copyWith(hour: 23, minute: 59, second: 59);
    return date.isAfter(startOfToday) && date.isBefore(endOfToday);
  }

  static String openHourFormatted(DateTime openingTime) {
    final dateFormatter = DateFormat('hh:mm a');
    final formattedOpeningTime = dateFormatter.format(openingTime);
    return formattedOpeningTime.toLowerCase();
  }
}
