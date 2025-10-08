import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/pj_app_bar_decorated_container.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/l10n/l10n.dart';

class GuestItem extends StatelessWidget {
  const GuestItem({required this.onPressSignIn, super.key});

  final AsyncCallback onPressSignIn;

  @override
  Widget build(BuildContext context) => PJAppBarDecoratedContainer(
    onTap: onPressSignIn,
    child: Container(
      alignment: Alignment.center,
      padding: EdgeInsets.only(left: PJPaddingValue.l.value),
      child: PJPappaSansText.h4(
        context.l10n.logIn.toUpperCase(),
        textAlign: TextAlign.center,
        color: context.pjColors.pepperonciniGreenBase,
      ),
    ),
  );
}
