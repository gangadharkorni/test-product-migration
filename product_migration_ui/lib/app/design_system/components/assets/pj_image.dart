import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';

class PJImage extends StatelessWidget {
  const PJImage(this.image, {super.key, this.height, this.width, this.boxFit});

  final PJAssetImage image;
  final double? height;
  final double? width;
  final BoxFit? boxFit;

  @override
  Widget build(BuildContext context) => Image.asset(image.path, height: height, width: width, fit: boxFit);
}
