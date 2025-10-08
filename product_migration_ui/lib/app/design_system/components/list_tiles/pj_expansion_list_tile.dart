import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/components.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';

class PJExpansionListTile extends StatelessWidget {
  const PJExpansionListTile({
    required this.title,
    required this.expandedContent,
    this.controller,
    this.subtitle,
    this.leading,
    this.trailing,
    this.expandedAlignment = Alignment.centerLeft,
    this.onExpansionChanged,
    super.key,
  });

  final String title;
  final Widget expandedContent;
  final ExpansibleController? controller;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Alignment expandedAlignment;
  final ValueChanged<bool>? onExpansionChanged;

  @override
  Widget build(BuildContext context) => ExpansionTile(
    controller: controller,
    title: PJSarabunText.bodyCopyDefault(title),
    subtitle: subtitle,
    leading: leading,
    trailing: trailing,
    expandedAlignment: expandedAlignment,
    onExpansionChanged: onExpansionChanged,
    shape: Border(
      top: BorderSide(color: context.pjColors.black300),
      bottom: BorderSide(color: context.pjColors.black300),
    ),
    children: [expandedContent],
  );
}
