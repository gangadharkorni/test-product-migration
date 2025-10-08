import 'package:json_annotation/json_annotation.dart';

class MonetaryConverter implements JsonConverter<double?, String?> {
  const MonetaryConverter();

  @override
  double? fromJson(String? value) => value != null ? double.tryParse(value) : null;

  @override
  String? toJson(double? value) => value?.toString();
}
