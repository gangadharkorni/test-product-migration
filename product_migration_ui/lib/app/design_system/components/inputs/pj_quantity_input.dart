import 'dart:math';

import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJQuantityInput extends StatefulWidget {
  const PJQuantityInput({required this.itemsQuantity, required this.onQuantityChanged, this.selectedQuantity = 1, super.key});

  final int selectedQuantity;
  final int itemsQuantity;
  final void Function(int) onQuantityChanged;

  @override
  State<PJQuantityInput> createState() => _PJQuantityInputState();
}

class _PJQuantityInputState extends State<PJQuantityInput> {
  final LayerLink _layerLink = LayerLink();
  final _scrollController = ScrollController();

  OverlayEntry? _overlayEntry;

  late int selectedQuantity = widget.selectedQuantity;
  bool isExpanded = false;

  double get size => min(300, widget.itemsQuantity * optionHeight);
  double get optionHeight => 32;
  double get width => 52;

  @override
  Widget build(BuildContext context) => CompositedTransformTarget(
    link: _layerLink,
    child: GestureDetector(
      onTap: _toggleDropdown,
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xs.value),
        decoration: BoxDecoration(
          color: context.pjColors.black100,
          borderRadius: BorderRadius.only(
            topLeft: isExpanded ? Radius.zero : PJRadius.s.value,
            topRight: isExpanded ? Radius.zero : PJRadius.s.value,
            bottomLeft: PJRadius.s.value,
            bottomRight: PJRadius.s.value,
          ),
          border: isExpanded ? Border(top: BorderSide(color: context.pjColors.black300)) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PJSarabunText.bodyCopyDefault('$selectedQuantity', fontWeight: PJSarabunFontWeight.bold),
            PJGap.xxxxs(),
            PJIcon(isExpanded ? PJAssetIcon.chevronDown : PJAssetIcon.chevronUp, iconSize: PJIconSize.s),
          ],
        ),
      ),
    ),
  );

  void _toggleDropdown() {
    if (isExpanded) {
      _removeOverlay();
      return;
    }

    _showOverlay();
  }

  void _showOverlay() {
    final color = context.pjColors.black100;
    final overlay = Overlay.of(context);
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: width,
        child: CompositedTransformFollower(
          link: _layerLink,
          offset: Offset(0, -size),
          showWhenUnlinked: false,
          child: Scrollbar(
            controller: _scrollController,
            child: Material(
              borderRadius: BorderRadius.only(topLeft: PJRadius.s.value, topRight: PJRadius.s.value),
              color: color,
              child: SizedBox(
                height: size,
                child: ListView.builder(
                  itemCount: widget.itemsQuantity,
                  padding: EdgeInsets.zero,
                  controller: _scrollController,
                  itemBuilder: (context, index) {
                    final value = index + 1;
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedQuantity = value);
                        _removeOverlay();
                        widget.onQuantityChanged(value);
                      },
                      child: SizedBox(
                        key: const ValueKey('quantity-option'),
                        height: optionHeight,
                        child: Center(
                          child: value == selectedQuantity
                              ? PJSarabunText.bodyCopyLarge('$value', fontWeight: PJSarabunFontWeight.bold)
                              : PJSarabunText.bodyCopyDefault('$value'),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final selectedOffset = (selectedQuantity - 1) * optionHeight;
      final maxScroll = _scrollController.position.maxScrollExtent;
      final clampedOffset = selectedOffset.clamp(0.0, maxScroll);
      _scrollController.jumpTo(clampedOffset);
    });

    setState(() => isExpanded = true);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() => isExpanded = false);
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }
}
