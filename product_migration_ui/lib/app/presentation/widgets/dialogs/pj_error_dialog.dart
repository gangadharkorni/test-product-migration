import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

Future<void> showPJErrorDialog(BuildContext context, {required String errorMessage, String? title}) {
  final l10n = context.l10n;
  return showPJOkDialog(context, title: title ?? l10n.defaultErrorTitle, text: errorMessage);
}

Future<void> showPJCartModifiedErrorDialog(BuildContext context, {required String errorMessage}) {
  final l10n = context.l10n;
  return showPJOkDialog(context, title: l10n.cartModified, text: errorMessage);
}
