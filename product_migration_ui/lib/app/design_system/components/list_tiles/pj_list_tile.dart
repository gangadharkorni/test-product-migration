import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJListTile extends StatelessWidget {
  const PJListTile({
    this.title,
    this.titleColor,
    this.subtitle,
    this.helperText,
    this.tooltipText,
    this.leading,
    this.trailing,
    this.top,
    this.onTap,
    this.contentPadding = 0,
    this.customTitle,
    this.titleAlignment,
    super.key,
  }) : assert(title != null || customTitle != null, 'Either title or customTitle must be provided');

  final String? title;
  final Color? titleColor;
  final Widget? subtitle;
  final String? helperText;
  final String? tooltipText;
  final Widget? leading;
  final Widget? trailing;
  final Widget? top;
  final void Function()? onTap;
  final double contentPadding;
  final Widget? customTitle;
  final ListTileTitleAlignment? titleAlignment;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.topLeft,
    children: [
      ?top,
      ListTile(
        titleAlignment: titleAlignment,
        contentPadding: contentPadding == 0 ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: contentPadding),
        title:
            customTitle ??
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title case final title?) Expanded(child: PJSarabunText.bodyCopyDefault(title, color: titleColor)),
                if (tooltipText case final tooltipText?) PJInfoTooltip(message: tooltipText),
              ],
            ),
        subtitle: subtitle != null || helperText != null
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (subtitle case final subtitle?) subtitle,
                  if (helperText case final helperText?) PJSarabunText.bodyCopyDefault(helperText),
                ],
              )
            : null,
        leading: leading,
        trailing: trailing,
        onTap: onTap,
      ),
    ],
  );
}
