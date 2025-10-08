import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/guest_item.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/home_app_bar_tile.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/papa_dough_balance.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/order_type.dart';
import 'package:papa_johns/l10n/l10n.dart';

class ExpandedHomeAppBarContent extends StatelessWidget {
  const ExpandedHomeAppBarContent({
    required this.isGuest,
    required this.orderType,
    required this.address,
    required this.orderReadyTime,
    required this.papaDoughBalance,
    required this.isLoadingPapaDoughBalance,
    required this.onChangeOrderType,
    required this.onPressStoreAddress,
    required this.onPressOrderReadyTime,
    required this.onPressPapaDoughBalance,
    required this.onPressSignIn,
    super.key,
  });

  final bool isGuest;
  final OrderType orderType;
  final String address;
  final String orderReadyTime;
  final double? papaDoughBalance;
  final bool isLoadingPapaDoughBalance;
  final Function(OrderType) onChangeOrderType;
  final AsyncCallback onPressStoreAddress;
  final AsyncCallback onPressOrderReadyTime;
  final VoidCallback onPressPapaDoughBalance;
  final AsyncCallback onPressSignIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.pjColors.papaGreenBase,
        borderRadius: BorderRadius.vertical(bottom: PJRadius.s.value),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(
              top: PJPaddingValue.m.value,
              left: PJPaddingValue.m.value,
              right: PJPaddingValue.m.value,
              bottom: PJPaddingValue.xxxs.value,
            ),
            decoration: BoxDecoration(
              color: context.pjColors.black50,
              boxShadow: [BoxShadow(color: context.pjColors.black900.withAlpha(25), blurRadius: 8, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PJOrderTypeButton(
                      selectedOrderType: orderType,
                      canChangeOrderType: (orderType) {
                        if (this.orderType != orderType) {
                          onChangeOrderType(orderType);
                        }
                        return false;
                      },
                    ),
                  ],
                ),
                PJGap.s(),
                HomeAppBarTile(
                  title: address,
                  leading: PJIcon(PJAssetIcon.location, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
                  trailing: PJIcon(PJAssetIcon.chevronRight, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
                  onTap: onPressStoreAddress,
                ),
                HomeAppBarTile(
                  title: l10n.time,
                  leading: PJIcon(PJAssetIcon.clock2, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xxxxs.value, horizontal: PJPaddingValue.xxxs.value),
                        decoration: BoxDecoration(color: context.pjColors.papaGreenBase, borderRadius: BorderRadius.all(PJRadius.m.value)),
                        child: PJSarabunText.bodyCopySmall(
                          orderReadyTime,
                          color: context.pjColors.black50,
                          fontWeight: PJSarabunFontWeight.bold,
                        ),
                      ),
                      PJIcon(PJAssetIcon.chevronRight, color: context.pjColors.papaGreenBase, iconSize: PJIconSize.xl),
                    ],
                  ),
                  onTap: onPressOrderReadyTime,
                ),
              ],
            ),
          ),
          if (isGuest) ...[
            DecoratedBox(
              decoration: BoxDecoration(
                color: context.pjColors.black50,
                borderRadius: BorderRadius.only(bottomLeft: PJRadius.s.value),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [GuestItem(onPressSignIn: onPressSignIn)],
              ),
            ),
          ] else
            DecoratedBox(
              decoration: BoxDecoration(
                color: context.pjColors.black50,
                borderRadius: BorderRadius.only(bottomLeft: PJRadius.s.value),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  PapaDoughBalance(
                    isLoadingPapaDoughBalance: isLoadingPapaDoughBalance,
                    papaDoughBalance: papaDoughBalance,
                    onPressPapaDoughBalance: onPressPapaDoughBalance,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
