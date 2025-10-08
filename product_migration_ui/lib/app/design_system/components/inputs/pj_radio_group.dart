import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/inputs/pj_radio.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJRadioGroupItem<T> {
  const PJRadioGroupItem({required this.label, required this.value, this.subtitle, this.labelColor, this.enabled = true});

  final String label;
  final Widget? subtitle;
  final Color? labelColor;
  final bool enabled;
  final T value;
}

enum PJRadioPosition { leading, trailing }

class PJRadioGroup<T> extends StatefulWidget {
  const PJRadioGroup({
    required this.items,
    required this.selectedValue,
    required this.onPickedItem,
    this.spacing = 8,
    this.radioPosition = PJRadioPosition.leading,
    super.key,
  });

  final List<PJRadioGroupItem<T>> items;
  final T? selectedValue;
  final ValueChanged<T?> onPickedItem;
  final double spacing;
  final PJRadioPosition radioPosition;

  @override
  State<PJRadioGroup<T>> createState() => _PJRadioGroupState<T>();
}

class _PJRadioGroupState<T> extends State<PJRadioGroup<T>> {
  T? selectedValue;

  @override
  void initState() {
    selectedValue = widget.selectedValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Column(
    spacing: widget.spacing,
    children: widget.items
        .map(
          (item) => ListTile(
            contentPadding: EdgeInsets.zero,
            enabled: item.enabled,
            onTap: () => _onSelectItem(item),
            leading: switch (widget.radioPosition) {
              PJRadioPosition.leading => _getItemRadio(item),
              PJRadioPosition.trailing => null,
            },
            trailing: switch (widget.radioPosition) {
              PJRadioPosition.leading => null,
              PJRadioPosition.trailing => _getItemRadio(item),
            },
            title: PJSarabunText.bodyCopyDefault(item.label, color: item.labelColor),
            subtitle: item.subtitle,
          ),
        )
        .toList(),
  );

  Widget _getItemRadio(PJRadioGroupItem<T> item) =>
      PJRadio(isSelected: item.value == selectedValue, enabled: item.enabled, onPressed: () => _onSelectItem(item));

  void _onSelectItem(PJRadioGroupItem<T> item) {
    if (item.value != selectedValue) {
      widget.onPickedItem(item.value);
      setState(() => selectedValue = item.value);
    }
  }
}
