import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/themes/themes.dart';

class PJDivider extends StatelessWidget {
  const PJDivider({super.key});

  @override
  Widget build(BuildContext context) => Divider(height: 1, color: context.pjColors.black300);
}
