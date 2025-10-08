import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PJTransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PJTransparentAppBar({super.key, this.systemOverlayStyle});

  final SystemUiOverlayStyle? systemOverlayStyle;

  @override
  Widget build(BuildContext context) =>
      AppBar(backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent, systemOverlayStyle: systemOverlayStyle);

  @override
  Size get preferredSize => const Size.fromHeight(0);
}
