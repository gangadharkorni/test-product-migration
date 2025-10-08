import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJBottomToolbar extends StatelessWidget {
  const PJBottomToolbar({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const PJDivider(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value, vertical: PJPaddingValue.xs.value),
          child: child,
        ),
      ],
    ),
  );
}
