import 'package:json_annotation/json_annotation.dart';

class DateTimeConverter implements JsonConverter<DateTime?, String?> {
  const DateTimeConverter();

  @override
  DateTime? fromJson(String? dateTime) => dateTime != null ? DateTime.parse(dateTime) : null;

  @override
  String? toJson(DateTime? dateTime) => dateTime?.toIso8601String();
}
