import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJSwitchListTile extends StatelessWidget {
  const PJSwitchListTile({required this.onChanged, required this.isSelected, required this.title, this.subtitle, super.key});

  final bool isSelected;
  final ValueChanged<bool>? onChanged;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => PJListTile(
    title: title,
    subtitle: subtitle != null ? PJSarabunText.bodyCopyDefault(subtitle!) : null,
    trailing: PJSwitch(key: Key(title), isSelected: isSelected, onChanged: onChanged),
  );
}
