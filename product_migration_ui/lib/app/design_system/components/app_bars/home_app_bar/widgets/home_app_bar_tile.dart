import 'package:flutter/widgets.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class HomeAppBarTile extends StatelessWidget {
  const HomeAppBarTile({required this.title, required this.leading, required this.trailing, super.key, this.onTap});

  final String title;
  final Widget leading;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xs.value),
      child: Row(
        children: [
          leading,
          PJGap.xs(),
          Expanded(child: PJSarabunText.bodyCopyLarge(title, color: context.pjColors.black900)),
          PJGap.xs(),
          trailing,
        ],
      ),
    ),
  );
}
