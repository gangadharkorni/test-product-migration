import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

Future<void> showPJTwoActionsDialog(
  BuildContext context, {
  required String title,
  required Widget content,
  required String primaryActionText,
  required String secondaryActionText,
  VoidCallback? onPrimaryButtonPressed,
  VoidCallback? onSecondaryButtonPressed,
}) {
  final navigator = Navigator.maybeOf(context);
  return showPJDialog(
    context,
    title: title,
    content: content,
    actions: [
      Flexible(
        child: PJOutlinedButton.medium(
          secondaryActionText,
          onPressed: () {
            if (navigator != null && navigator.canPop()) {
              navigator.pop();
            }
            onSecondaryButtonPressed?.call();
          },
        ),
      ),
      Flexible(
        child: PJFilledButton.medium(
          primaryActionText,
          onPressed: () {
            if (navigator != null && navigator.canPop()) {
              navigator.pop();
            }
            onPrimaryButtonPressed?.call();
          },
        ),
      ),
    ],
  );
}
