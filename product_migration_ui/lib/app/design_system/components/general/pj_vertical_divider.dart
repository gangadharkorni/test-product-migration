import 'package:flutter/material.dart';

class PJVerticalDivider extends StatelessWidget {
  const PJVerticalDivider({this.color, super.key});

  final Color? color;

  @override
  Widget build(BuildContext context) => VerticalDivider(width: 1, color: color);
}
