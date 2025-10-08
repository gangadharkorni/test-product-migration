import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/painters/pj_dashed_line_painter.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDashedDivider extends StatelessWidget {
  const PJDashedDivider({super.key, this.height = 1, this.dashWidth = 3, this.dashSpace = 3, this.color});

  final double height;
  final double dashWidth;
  final double dashSpace;
  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: CustomPaint(
      painter: PJDashedLinePainter(dashWidth: dashWidth, dashSpace: dashSpace, color: color ?? context.pjColors.black300),
    ),
  );
}
