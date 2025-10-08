import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJChip extends StatelessWidget {
  const PJChip({required this.label, super.key, this.onDeleted});

  final String label;
  final Function()? onDeleted;

  @override
  Widget build(BuildContext context) => Chip(label: Text(label), onDeleted: onDeleted, deleteIcon: const PJIcon(PJAssetIcon.close));
}
