import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_monetary_utils.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/pj_app_bar_decorated_container.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PapaDoughBalance extends StatelessWidget {
  const PapaDoughBalance({
    required this.papaDoughBalance,
    required this.isLoadingPapaDoughBalance,
    this.onPressPapaDoughBalance,
    super.key,
  });

  final double? papaDoughBalance;
  final bool isLoadingPapaDoughBalance;
  final VoidCallback? onPressPapaDoughBalance;

  @override
  Widget build(BuildContext context) => PJAppBarDecoratedContainer(
    onTap: onPressPapaDoughBalance,
    child: isLoadingPapaDoughBalance
        ? Center(
            child: Container(
              margin: EdgeInsets.only(left: PJPaddingValue.l.value),
              height: PJUiConstants.papaDoughLoadingSize,
              width: PJUiConstants.papaDoughLoadingSize,
              child: CircularProgressIndicator(backgroundColor: Colors.white, color: context.pjColors.pepperonciniGreenBase),
            ),
          )
        : Container(
            alignment: Alignment.center,
            padding: EdgeInsets.only(left: PJPaddingValue.xxl.value, right: PJPaddingValue.m.value),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PJIcon(PJAssetIcon.wallet, iconSize: PJIconSize.xxl, color: context.pjColors.pepperonciniGreenBase),
                PJGap.xxxs(),
                PJPappaSansText.h3(
                  papaDoughBalance == null ? '-' : PJMonetaryUtils.getMonetaryValue(papaDoughBalance),
                  color: context.pjColors.pepperonciniGreenBase,
                ),
              ],
            ),
          ),
  );
}
