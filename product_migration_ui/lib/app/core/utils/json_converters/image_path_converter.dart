import 'package:json_annotation/json_annotation.dart';
import 'package:papa_johns/env/env.dart';

class ImagePathConverter implements JsonConverter<String, String> {
  const ImagePathConverter();

  @override
  String fromJson(String imagePath) => '${Env.baseUrl}$imagePath';

  @override
  String toJson(String image) => image.replaceAll(Env.baseUrl, '');
}
