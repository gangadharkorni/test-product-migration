import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDragHandle extends StatelessWidget {
  const PJDragHandle({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: 4,
    width: 50,
    decoration: BoxDecoration(color: context.pjColors.black500, borderRadius: BorderRadius.all(PJRadius.xxs.value)),
  );
}
