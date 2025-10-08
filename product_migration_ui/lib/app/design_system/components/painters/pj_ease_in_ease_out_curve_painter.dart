import 'package:flutter/material.dart';

class PJEaseInOutCurvePainter extends CustomPainter {
  PJEaseInOutCurvePainter({required this.fillColor});

  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.5);
    path.arcToPoint(Offset(size.width - 16, size.height), radius: const Radius.circular(16));
    path.lineTo(0, size.height);
    path.cubicTo(30, 35, 10, 0, 45, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
