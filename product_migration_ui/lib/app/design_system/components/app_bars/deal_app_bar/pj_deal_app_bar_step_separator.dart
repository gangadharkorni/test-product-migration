import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDealAppBarStepSeparator extends StatelessWidget {
  const PJDealAppBarStepSeparator({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 4,
    height: 4,
    margin: EdgeInsets.only(right: PJPaddingValue.xxs.value, left: PJPaddingValue.xxs.value, bottom: PJPaddingValue.s.value),
    decoration: BoxDecoration(color: context.pjColors.black400, shape: BoxShape.circle),
  );
}
