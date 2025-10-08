import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDefaultListTile extends StatelessWidget {
  const PJDefaultListTile({required this.title, required this.onTap, this.subtitle, this.subtitleColor, super.key});

  final String title;
  final String? subtitle;
  final Color? subtitleColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) => PJListTile(
    title: title,
    subtitle: subtitle != null ? PJSarabunText.bodyCopyDefault(subtitle!, color: subtitleColor) : null,
    trailing: onTap == null ? null : const PJIcon(PJAssetIcon.chevronRight, iconSize: PJIconSize.s),
    onTap: onTap,
    contentPadding: PJPaddingValue.s.value,
  );
}
