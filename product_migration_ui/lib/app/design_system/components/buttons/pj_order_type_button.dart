import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/order_type.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

enum PJOrderTypeButtonColor { normal, alternative }

class PJOrderTypeButton extends StatefulWidget {
  const PJOrderTypeButton({
    required this.selectedOrderType,
    this.onChangeOrderType,
    this.canChangeOrderType,
    this.color = PJOrderTypeButtonColor.normal,
    super.key,
  });

  final OrderType selectedOrderType;
  final void Function(OrderType)? onChangeOrderType;
  final bool Function(OrderType)? canChangeOrderType;
  final PJOrderTypeButtonColor color;

  @override
  State<PJOrderTypeButton> createState() => _PJOrderTypeButtonState();
}

class _PJOrderTypeButtonState extends State<PJOrderTypeButton> {
  late OrderType selectedOrderType;

  int get buttonsQuantity => OrderType.values.length;

  @override
  void initState() {
    selectedOrderType = widget.selectedOrderType;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final buttonHeight = 36 * MediaQuery.of(context).textScaler.scale(1);
    return Container(
      width: buttonsQuantity * PJUiConstants.orderTypeButtonWidth,
      height: buttonHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(PJRadius.xl.value),
        border: switch (widget.color) {
          PJOrderTypeButtonColor.normal => Border.all(color: context.pjColors.papaGreenBase),
          PJOrderTypeButtonColor.alternative => null,
        },
        color: switch (widget.color) {
          PJOrderTypeButtonColor.normal => context.pjColors.black100,
          PJOrderTypeButtonColor.alternative => context.pjColors.papaGreen900,
        },
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: selectedOrderType == OrderType.delivery ? Alignment.centerLeft : Alignment.centerRight,
            child: Container(
              width: PJUiConstants.orderTypeButtonWidth,
              height: buttonHeight,
              decoration: BoxDecoration(
                color: switch (widget.color) {
                  PJOrderTypeButtonColor.normal => context.pjColors.papaGreenBase,
                  PJOrderTypeButtonColor.alternative => context.pjColors.pepperonciniGreenBase,
                },
                borderRadius: BorderRadius.all(PJRadius.m.value),
              ),
            ),
          ),
          Row(children: OrderType.values.map((orderType) => _buildOrderTypeButtonSegment(context, orderType)).toList()),
        ],
      ),
    );
  }

  Widget _buildOrderTypeButtonSegment(BuildContext context, OrderType orderType) {
    final l10n = context.l10n;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          final canChange = widget.canChangeOrderType?.call(orderType) ?? true;
          if (orderType != selectedOrderType && canChange) {
            setState(() => selectedOrderType = orderType);
            widget.onChangeOrderType?.call(orderType);
          }
        },
        child: Container(
          alignment: Alignment.center,
          child: PJPappaSansText.h4(
            switch (orderType) {
              OrderType.delivery => l10n.delivery.toUpperCase(),
              OrderType.carryout => l10n.carryout.toUpperCase(),
            },
            color: selectedOrderType == orderType
                ? switch (widget.color) {
                    PJOrderTypeButtonColor.normal => context.pjColors.black100,
                    PJOrderTypeButtonColor.alternative => context.pjColors.black900,
                  }
                : switch (widget.color) {
                    PJOrderTypeButtonColor.normal => context.pjColors.papaGreenBase,
                    PJOrderTypeButtonColor.alternative => context.pjColors.black100,
                  },
          ),
        ),
      ),
    );
  }
}
