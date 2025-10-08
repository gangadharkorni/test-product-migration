import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_platform_utils.dart';
import 'package:papa_johns/app/design_system/themes/pj_color_extension.dart';

class PJLoadingIndicator extends StatelessWidget {
  const PJLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) => PJPlatformUtils.isAndroid
      ? CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(context.pjColors.papaGreen900))
      : CupertinoActivityIndicator(color: context.pjColors.papaGreen900);
}
