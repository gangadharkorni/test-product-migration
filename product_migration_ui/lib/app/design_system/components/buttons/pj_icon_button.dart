import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_icon.dart';

class PJIconButton extends StatelessWidget {
  const PJIconButton({required this.icon, required this.onPressed, super.key});

  final PJIcon icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => IconButton(icon: icon, onPressed: onPressed);
}
