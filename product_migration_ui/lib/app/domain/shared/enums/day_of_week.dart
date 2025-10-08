import 'package:json_annotation/json_annotation.dart';

enum DayOfWeek {
  @JsonValue('MONDAY')
  monday(1, 'MONDAY'),
  @JsonValue('TUESDAY')
  tuesday(2, 'TUESDAY'),
  @JsonValue('WEDNESDAY')
  wednesday(3, 'WEDNESDAY'),
  @JsonValue('THURSDAY')
  thursday(4, 'THURSDAY'),
  @JsonValue('FRIDAY')
  friday(5, 'FRIDAY'),
  @JsonValue('SATURDAY')
  saturday(6, 'SATURDAY'),
  @JsonValue('SUNDAY')
  sunday(7, 'SUNDAY');

  const DayOfWeek(this.id, this.value);
  final int id;
  final String value;
}
