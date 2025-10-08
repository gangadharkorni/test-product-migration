import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/guest_item.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/papa_dough_balance.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/order_type.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

class CollapsedHomeAppBarContent extends StatelessWidget {
  const CollapsedHomeAppBarContent({
    required this.orderType,
    required this.address,
    required this.orderReadyTime,
    required this.papaDoughBalance,
    required this.isGuest,
    required this.isLoadingPapaDoughBalance,
    required this.onPressStoreAddress,
    required this.onPressSignIn,
    required this.onPressPapaDoughBalance,
    super.key,
  });

  final OrderType orderType;
  final String address;
  final String orderReadyTime;
  final double? papaDoughBalance;
  final bool isGuest;
  final bool isLoadingPapaDoughBalance;
  final VoidCallback onPressStoreAddress;
  final AsyncCallback onPressSignIn;
  final VoidCallback onPressPapaDoughBalance;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onPressStoreAddress,
            child: Padding(
              padding: EdgeInsets.only(left: PJPaddingValue.xs.value),
              child: Column(
                children: [
                  Row(
                    children: [
                      PJSarabunText.bodyCopySmall(
                        orderType.value.toUpperCase(),
                        color: context.pjColors.papaGreenBase,
                        fontWeight: PJSarabunFontWeight.bold,
                      ),
                      PJGap.xxxs(),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xxxxs.value, horizontal: PJPaddingValue.xxxs.value),
                        decoration: BoxDecoration(color: context.pjColors.papaGreenBase, borderRadius: BorderRadius.all(PJRadius.m.value)),
                        child: PJSarabunText.bodyCopySmall(
                          orderReadyTime,
                          color: context.pjColors.black50,
                          fontWeight: PJSarabunFontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          address,
                          style: PJTextStyle.sarabunBodyCopyLarge(color: context.pjColors.black900).copyWith(height: 1.22),
                          maxLines: 1,
                          textAlign: TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      PJGap.xxxs(),
                      PJIcon(PJAssetIcon.chevronDown, color: context.pjColors.black900, iconSize: PJIconSize.l),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isGuest)
          SizedBox(
            height: PJUiConstants.homeAppBarCollapsedHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [GuestItem(onPressSignIn: onPressSignIn)],
            ),
          ),
        if (!isGuest && papaDoughBalance != null || isLoadingPapaDoughBalance)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(left: PJPaddingValue.xxl.value),
                child: PJSarabunText.bodyCopySmall(l10n.trademarkPapaDough, color: context.pjColors.black900, textAlign: TextAlign.left),
              ),
              PJGap.xxs(),
              PapaDoughBalance(
                isLoadingPapaDoughBalance: isLoadingPapaDoughBalance,
                papaDoughBalance: papaDoughBalance,
                onPressPapaDoughBalance: onPressPapaDoughBalance,
              ),
            ],
          ),
      ],
    );
  }
}
