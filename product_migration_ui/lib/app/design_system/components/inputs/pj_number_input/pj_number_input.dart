import 'dart:async';

import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_number_input/pj_number_input_collapsed.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_number_input/pj_number_input_expanded.dart';

class PJNumberInput extends StatefulWidget {
  const PJNumberInput({
    required this.initialQuantity,
    required this.maximumQuantity,
    required this.quantityText,
    required this.onQuantityChanged,
    required this.colorVariation,
    this.outOfLimitText,
    this.secondsToAutoCollapse = 2,
    super.key,
  });

  final int initialQuantity;
  final int maximumQuantity;
  final String quantityText;
  final String? outOfLimitText;
  final Function(int num)? onQuantityChanged;
  final PJNumberInputColor colorVariation;
  final int secondsToAutoCollapse;

  @override
  State<PJNumberInput> createState() => _PJNumberInputState();
}

class _PJNumberInputState extends State<PJNumberInput> {
  late int quantity;
  late int previousQuantity;
  Timer? autoCollapseTimer;
  bool expanded = false;

  @override
  void initState() {
    quantity = widget.initialQuantity;
    previousQuantity = widget.initialQuantity;
    super.initState();
  }

  @override
  void dispose() {
    autoCollapseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 500),
    child: expanded
        ? PJNumberInputExpanded(
            initialQuantity: quantity,
            maximumQuantity: widget.maximumQuantity,
            quantityText: widget.quantityText,
            outOfLimitText: widget.outOfLimitText,
            onQuantityChanged: (widget.onQuantityChanged != null)
                ? (newQuantity) {
                    if (newQuantity == 0) {
                      widget.onQuantityChanged?.call(0);
                    }
                    quantity = newQuantity;
                    _resetTimer(widget.secondsToAutoCollapse);
                  }
                : null,
            colorVariation: widget.colorVariation,
          )
        : GestureDetector(
            onTap: () {
              setState(() {
                expanded = !expanded;
                _resetTimer(widget.secondsToAutoCollapse);
              });
            },
            child: PJNumberInputCollapsed(
              quantity: quantity,
              quantityText: widget.quantityText,
              enabled: widget.onQuantityChanged != null,
              colorVariation: widget.colorVariation,
            ),
          ),
  );

  void _resetTimer(int delay) {
    autoCollapseTimer?.cancel();
    autoCollapseTimer = Timer(Duration(seconds: delay), () {
      setState(() {
        expanded = !expanded;
        if (quantity != previousQuantity) {
          widget.onQuantityChanged?.call(quantity);
          previousQuantity = quantity;
        }
      });
    });
  }
}

enum PJNumberInputColor { papaGreen, white }
