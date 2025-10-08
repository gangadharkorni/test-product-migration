import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/collapsed_home_app_bar_content.dart';
import 'package:papa_johns/app/design_system/components/app_bars/home_app_bar/widgets/expanded_home_app_bar_content.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/order_type.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJHomeAppBar extends StatelessWidget {
  const PJHomeAppBar({
    required this.orderType,
    required this.address,
    required this.isGuest,
    required this.papaDoughBalance,
    required this.orderReadyTime,
    required this.isLoadingPapaDoughBalance,
    required this.isCollapsed,
    required this.isHomeExpandedHeaderEnabled,
    required this.onPressStoreAddress,
    required this.onPressToExpandBar,
    required this.onChangeOrderType,
    required this.onPressSignIn,
    required this.onPressPapaDoughBalance,
    required this.onPressOrderReadyTime,
    super.key,
  });

  final OrderType orderType;
  final String address;
  final bool isGuest;
  final double? papaDoughBalance;
  final String orderReadyTime;
  final bool isLoadingPapaDoughBalance;
  final bool isCollapsed;
  final bool isHomeExpandedHeaderEnabled;
  final AsyncCallback onPressStoreAddress;
  final VoidCallback onPressToExpandBar;
  final Function(OrderType) onChangeOrderType;
  final AsyncCallback onPressSignIn;
  final VoidCallback onPressPapaDoughBalance;
  final AsyncCallback onPressOrderReadyTime;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.zero,
    decoration: BoxDecoration(
      color: context.pjColors.black50,
      borderRadius: BorderRadius.vertical(bottom: PJRadius.s.value),
      boxShadow: [BoxShadow(color: context.pjColors.black900.withAlpha(25), blurRadius: 8, offset: const Offset(0, 4))],
    ),
    child: SafeArea(
      child: SizedBox(
        height: isCollapsed ? PJUiConstants.homeAppBarCollapsedHeight : null,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isCollapsed)
                    CollapsedHomeAppBarContent(
                      orderType: orderType,
                      address: address,
                      orderReadyTime: orderReadyTime,
                      papaDoughBalance: papaDoughBalance,
                      isGuest: isGuest,
                      isLoadingPapaDoughBalance: isLoadingPapaDoughBalance,
                      onPressStoreAddress: isHomeExpandedHeaderEnabled ? onPressToExpandBar : onPressStoreAddress,
                      onPressSignIn: onPressSignIn,
                      onPressPapaDoughBalance: onPressPapaDoughBalance,
                    )
                  else
                    ExpandedHomeAppBarContent(
                      isGuest: isGuest,
                      orderType: orderType,
                      address: address,
                      orderReadyTime: orderReadyTime,
                      papaDoughBalance: papaDoughBalance,
                      isLoadingPapaDoughBalance: isLoadingPapaDoughBalance,
                      onChangeOrderType: onChangeOrderType,
                      onPressStoreAddress: onPressStoreAddress,
                      onPressOrderReadyTime: onPressOrderReadyTime,
                      onPressPapaDoughBalance: onPressPapaDoughBalance,
                      onPressSignIn: onPressSignIn,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
