import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/alerts/pj_alert_container.dart';

enum PJAlertType { success, error, warning, information }

class PJAlert extends SnackBar {
  PJAlert(
    BuildContext context, {
    required PJAlertType type,
    required String text,
    String? title,
    String? actionLabel,
    VoidCallback? action,
    super.key,
  }) : super(
         behavior: SnackBarBehavior.floating,
         backgroundColor: Colors.transparent,
         elevation: 0,
         padding: EdgeInsets.zero,
         content: PJAlertContainer(
           type: type,
           text: text,
           title: title,
           actionLabel: actionLabel,
           action: action,
           closeAction: () => ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar(),
         ),
       );
}
