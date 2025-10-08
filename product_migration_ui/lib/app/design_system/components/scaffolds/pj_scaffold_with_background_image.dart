import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJScaffoldWithBackgroundImage extends StatelessWidget {
  const PJScaffoldWithBackgroundImage({required this.image, required this.content, super.key});

  final PJAssetImage image;
  final Widget content;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        SizedBox.expand(
          child: FittedBox(fit: BoxFit.cover, child: PJImage(image)),
        ),
        Positioned(bottom: 0, top: 0, left: 0, right: 0, child: content),
      ],
    ),
  );
}
