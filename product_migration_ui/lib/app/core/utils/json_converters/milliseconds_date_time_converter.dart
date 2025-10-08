import 'package:json_annotation/json_annotation.dart';

class MillisecondsDateTimeConverter implements JsonConverter<DateTime, int> {
  const MillisecondsDateTimeConverter();
  @override
  DateTime fromJson(int milliseconds) => DateTime.fromMillisecondsSinceEpoch(milliseconds);

  @override
  int toJson(DateTime object) => object.millisecondsSinceEpoch;
}
