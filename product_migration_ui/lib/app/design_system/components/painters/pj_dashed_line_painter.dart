import 'package:flutter/material.dart';

class PJDashedLinePainter extends CustomPainter {
  PJDashedLinePainter({required this.dashWidth, required this.dashSpace, required this.color});

  final double dashWidth;
  final double dashSpace;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.height;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
