import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/dialogs/pj_one_action_dialog.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

Future<void> showPJOkDialog(BuildContext context, {required String title, required String text, VoidCallback? onOkPressed}) {
  final l10n = context.l10n;
  return showOneActionDialog(
    context,
    title: title,
    content: PJSarabunText.bodyCopyDefault(text, textAlign: TextAlign.center),
    buttonText: l10n.ok,
    onButtonPressed: onOkPressed,
  );
}
