import 'package:json_annotation/json_annotation.dart';

class HourDateTimeConverter implements JsonConverter<DateTime, String> {
  const HourDateTimeConverter();

  @override
  DateTime fromJson(String timeString) {
    final parts = timeString.split(':');
    final hours = int.parse(parts[0]);
    final minutes = int.parse(parts[1]);
    final seconds = double.parse(parts[2]).toInt();
    final today = DateTime.now();
    return DateTime.utc(today.year, today.month, today.day, hours, minutes, seconds);
  }

  @override
  String toJson(DateTime object) =>
      '${object.hour.toString().padLeft(2, '0')}:${object.minute.toString().padLeft(2, '0')}:${object.second.toString().padLeft(2, '0')}.000';
}
