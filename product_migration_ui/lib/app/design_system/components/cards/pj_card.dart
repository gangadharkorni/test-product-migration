import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJCard extends StatelessWidget {
  const PJCard({required this.child, this.backgroundColor, this.borderColor, this.borderWidth = 1, this.margin, super.key});

  final Widget child;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    shadowColor: Colors.transparent,
    margin: margin ?? EdgeInsets.only(bottom: PJPaddingValue.s.value),
    child: DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? context.pjColors.black300, width: borderWidth),
        borderRadius: BorderRadius.all(PJRadius.xs.value),
        color: backgroundColor,
      ),
      child: child,
    ),
  );
}
