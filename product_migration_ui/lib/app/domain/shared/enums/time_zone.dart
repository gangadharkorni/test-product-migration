import 'package:json_annotation/json_annotation.dart';

enum TimeZone {
  @JsonValue('EST')
  est('EST', -4, -5),
  @JsonValue('CST')
  cst('CST', -5, -6),
  @JsonValue('MST')
  mst('MST', -6, -7),
  @JsonValue('PST')
  pst('PST', -7, -8),
  @JsonValue('AKST')
  akst('AKST', -8, -9),
  @JsonValue('HST')
  hst('HST', -9, -10),
  @JsonValue('UTC')
  unknown('UTC', 0, 0);

  const TimeZone(this.code, this.dayLightHourOffset, this.standardHourOffset);

  final String code;
  final int dayLightHourOffset;
  final int standardHourOffset;
}
