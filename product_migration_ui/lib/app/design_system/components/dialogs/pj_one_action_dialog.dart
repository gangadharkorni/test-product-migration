import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

Future<void> showOneActionDialog(
  BuildContext context, {
  required String title,
  required Widget content,
  required String buttonText,
  VoidCallback? onButtonPressed,
}) {
  final navigator = Navigator.maybeOf(context);
  return showPJDialog(
    context,
    title: title,
    content: content,
    actions: [
      PJFilledButton.medium(
        buttonText,
        onPressed: () {
          if (navigator != null && navigator.canPop()) {
            navigator.pop();
          }
          onButtonPressed?.call();
        },
      ),
    ],
  );
}
