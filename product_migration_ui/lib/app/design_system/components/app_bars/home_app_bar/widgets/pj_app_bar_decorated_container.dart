import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/painters/pj_custom_paint.dart';
import 'package:papa_johns/app/design_system/components/painters/pj_ease_in_ease_out_curve_painter.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJAppBarDecoratedContainer extends StatelessWidget {
  const PJAppBarDecoratedContainer({required this.child, this.onTap, super.key});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: PJUiConstants.decoratedContainerMinWidth,
        minHeight: PJUiConstants.decoratedContainerMinHeight,
        maxHeight: PJUiConstants.decoratedContainerMaxHeight,
      ),
      child: PJCustomPaint(
        painter: PJEaseInOutCurvePainter(fillColor: context.pjColors.papaGreenBase),
        child: child,
      ),
    ),
  );
}
