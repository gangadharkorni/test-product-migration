import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDropDownItem<T> {
  PJDropDownItem({required this.label, required this.item});

  final String label;
  final T item;
}

class PJDropDown<T> extends StatelessWidget {
  const PJDropDown({
    required this.items,
    required this.selectedItem,
    required this.onPickedItem,
    required this.itemAsString,
    this.filterFn,
    this.compareFn,
    this.hint,
    this.label,
    this.enabled = true,
    this.allowClear = true,
    super.key,
  });

  final List<T> items;
  final T? selectedItem;
  final ValueChanged<T?>? onPickedItem;
  final String Function(T item) itemAsString;
  final DropdownSearchFilterFn<T>? filterFn;
  final bool Function(T a, T b)? compareFn;

  final String? hint;
  final String? label;
  final bool enabled;
  final bool allowClear;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (label != null) ...[PJSarabunText.bodyCopyDefault(label!), PJGap.xxs()],
      DropdownSearch<T>(
        key: const ValueKey('dropdown'),
        enabled: enabled,
        filterFn: filterFn,
        decoratorProps: DropDownDecoratorProps(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.fromLTRB(PJPaddingValue.s.value, 0, PJPaddingValue.s.value, PJPaddingValue.xs.value),
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: PJTextSize.bodyCopyDefault.size,
              height: PJTextSize.bodyCopyDefault.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
            ),
            errorStyle: TextStyle(
              fontSize: PJTextSize.bodyCopySmall.size,
              height: PJTextSize.bodyCopySmall.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
            ),
            helperStyle: TextStyle(
              fontSize: PJTextSize.bodyCopySmall.size,
              height: PJTextSize.bodyCopySmall.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.black300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.black300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.papaGreenBase),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.black300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.redBase),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.redBase),
            ),
            filled: !enabled,
            fillColor: enabled ? null : context.pjColors.black300,
          ),
        ),
        items: (_, _) => items,
        compareFn: (a, b) => compareFn?.call(a, b) ?? a == b,
        itemAsString: itemAsString,
        selectedItem: selectedItem,
        onChanged: onPickedItem,
        suffixProps: DropdownSuffixProps(
          clearButtonProps: ClearButtonProps(
            icon: const PJIcon(PJAssetIcon.close, iconSize: PJIconSize.s),
            isVisible: selectedItem != null && allowClear,
            visualDensity: VisualDensity.compact,
          ),
          dropdownButtonProps: const DropdownButtonProps(
            iconOpened: PJIcon(PJAssetIcon.chevronUp, iconSize: PJIconSize.s),
            iconClosed: PJIcon(PJAssetIcon.chevronDown, iconSize: PJIconSize.s),
          ),
        ),
        popupProps: PopupProps.menu(fit: FlexFit.loose, showSearchBox: filterFn != null, searchDelay: Duration.zero),
      ),
    ],
  );
}
