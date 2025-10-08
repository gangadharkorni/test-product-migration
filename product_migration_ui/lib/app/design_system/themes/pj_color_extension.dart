import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/themes/pj_colors.dart';

extension PJColorStyleExtension on BuildContext {
  PJColors get pjColors => Theme.of(this).extension<PJColors>()!;
}
