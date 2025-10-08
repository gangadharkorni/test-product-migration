import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_sarabun_text.dart';

class PJActionSheetListTile extends StatelessWidget {
  const PJActionSheetListTile({
    required this.title,
    this.titleColor,
    this.subtitle,
    this.leading,
    this.trailing,
    this.top,
    this.contentPadding = 0,
    this.onTap,
    super.key,
  });

  final String title;
  final Color? titleColor;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? top;
  final double contentPadding;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.topLeft,
    children: [
      if (top != null) Positioned(left: contentPadding, child: top!),
      ListTile(
        contentPadding: contentPadding == 0 ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: contentPadding),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [PJSarabunText.bodyCopyDefault(title, color: titleColor)],
        ),
        subtitle: subtitle != null ? PJSarabunText.bodyCopyDefault(subtitle!) : null,
        leading: leading,
        trailing: trailing,
        onTap: onTap,
      ),
    ],
  );
}
