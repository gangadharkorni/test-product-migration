import 'package:flutter/material.dart';

class PJCustomPaint extends StatelessWidget {
  const PJCustomPaint({required this.painter, required this.child, super.key});

  final Widget? child;
  final CustomPainter painter;

  @override
  Widget build(BuildContext context) => CustomPaint(painter: painter, child: child);
}
