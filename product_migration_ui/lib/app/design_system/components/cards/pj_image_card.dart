import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJImageCard extends StatelessWidget {
  const PJImageCard({required this.label, required this.imageUrl, this.onTap, super.key});

  final String label;
  final String imageUrl;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) => PJBounceable(
    onTap: onTap,
    child: Stack(
      alignment: Alignment.bottomLeft,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        Positioned(
          bottom: 6,
          left: 6,
          child: PJPappaSansText.bodyCopyLarge(label, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ],
    ),
  );
}
