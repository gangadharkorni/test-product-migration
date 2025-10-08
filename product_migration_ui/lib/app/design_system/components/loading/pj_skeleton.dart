import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PJSkeleton extends StatelessWidget {
  const PJSkeleton({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Skeletonizer(
    effect: ShimmerEffect(
      baseColor: context.pjColors.black300,
      highlightColor: context.pjColors.black300,
      duration: const Duration(milliseconds: 500),
    ),
    containersColor: context.pjColors.black300,
    child: child,
  );
}
