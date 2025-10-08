import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTypeAheadTextField<T> extends StatelessWidget {
  const PJTypeAheadTextField({
    required this.onSearch,
    required this.itemBuilder,
    required this.onItemSelected,
    this.label,
    this.suffixIcon,
    this.emptyResultContent,
    this.suggestionsController,
    super.key,
  });

  final Future<List<T>> Function(String) onSearch;
  final Widget Function(BuildContext, T) itemBuilder;
  final void Function(T) onItemSelected;
  final String? label;
  final Widget? suffixIcon;
  final Widget? emptyResultContent;
  final SuggestionsController<T>? suggestionsController;

  @override
  Widget build(BuildContext context) => TypeAheadField<T>(
    suggestionsCallback: (input) {
      if (input.isEmpty) {
        return [];
      }
      return onSearch(input);
    },
    hideOnError: true,
    hideOnUnfocus: false,
    hideWithKeyboard: false,
    retainOnLoading: false,
    emptyBuilder: emptyResultContent != null
        ? (context) => Padding(padding: EdgeInsets.all(PJPaddingValue.xs.value), child: emptyResultContent)
        : null,
    loadingBuilder: (context) => Padding(
      padding: EdgeInsets.symmetric(vertical: PJPaddingValue.xs.value),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Center(child: PJLoadingIndicator())],
      ),
    ),
    builder: (context, controller, focusNode) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[PJSarabunText.bodyCopyDefault(label!), PJGap.xxs()],
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.text,
          textAlignVertical: TextAlignVertical.center,
          style: TextStyle(
            fontSize: PJTextSize.bodyCopyDefault.size,
            height: PJTextSize.bodyCopyDefault.lineHeight,
            fontFamily: PJFont.sarabun.fontFamily,
            fontWeight: PJSarabunFontWeight.regular.weight,
          ),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.fromLTRB(PJPaddingValue.s.value, 0, PJPaddingValue.s.value, PJPaddingValue.xs.value),
            suffixIcon: suffixIcon,
            suffixIconConstraints: BoxConstraints(minHeight: PJIconSize.l.size, minWidth: PJIconSize.l.size),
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
          ),
        ),
      ],
    ),
    itemBuilder: itemBuilder,
    onSelected: onItemSelected,
    suggestionsController: suggestionsController,
  );
}
