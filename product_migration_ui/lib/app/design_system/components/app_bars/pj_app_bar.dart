import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PJAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions = const [],
    this.bottom,
    this.automaticallyImplyLeading = true,
    this.height,
    this.transparentBackground = false,
    this.showBottomDivider = true,
    this.leadingWidth,
  }) : super();

  final String? title;
  final Widget? leading;
  final List<Widget> actions;
  final bool automaticallyImplyLeading;
  final PreferredSizeWidget? bottom;
  final double? height;
  final bool transparentBackground;
  final bool showBottomDivider;
  final double? leadingWidth;

  @override
  Widget build(BuildContext context) => AppBar(
    leading: leading,
    automaticallyImplyLeading: automaticallyImplyLeading,
    leadingWidth: leadingWidth,
    backgroundColor: transparentBackground ? Colors.transparent : Theme.of(context).colorScheme.onPrimary,
    forceMaterialTransparency: transparentBackground,
    title: switch (title) {
      final String title => PJPappaSansText.h3(title.toUpperCase()),
      _ => null,
    },
    scrolledUnderElevation: 0,
    centerTitle: true,
    bottom:
        bottom ??
        PreferredSize(preferredSize: const Size.fromHeight(1), child: showBottomDivider ? const PJDivider() : const SizedBox.shrink()),
    actions: actions,
  );

  @override
  Size get preferredSize => Size.fromHeight(height ?? PJUiConstants.pageHeaderHeight);
}
