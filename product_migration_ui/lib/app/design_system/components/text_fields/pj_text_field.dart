import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTextField extends StatefulWidget {
  const PJTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.enabled = true,
    this.maxLength,
    this.obscureText = false,
    this.inputFormatters,
    this.keyboardType,
    this.suffix,
    this.suffixIcon,
    this.textInputAction,
    this.focusNode,
    this.autoValidateMode,
    this.autocorrect,
    this.textCapitalization,
    this.minLines,
    this.maxLines = 1,
    this.semanticsIdentifier,
    this.showCharactersCounter = false,
  });

  const PJTextField.search({
    required this.onFieldSubmitted,
    required this.keyboardType,
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.maxLength,
    this.obscureText = false,
    this.inputFormatters,
    this.suffix,
    this.suffixIcon,
    this.focusNode,
    this.autoValidateMode,
    this.autocorrect = false,
    this.textCapitalization = TextCapitalization.none,
    this.minLines,
    this.maxLines = 1,
    this.semanticsIdentifier,
    this.showCharactersCounter = false,
  }) : textInputAction = TextInputAction.search;

  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final void Function()? onFieldSubmitted;
  final bool enabled;
  final int? maxLength;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final Widget? suffix;
  final Widget? suffixIcon;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final AutovalidateMode? autoValidateMode;
  final bool? autocorrect;
  final TextCapitalization? textCapitalization;
  final int? minLines;
  final int? maxLines;
  final String? semanticsIdentifier;
  final bool showCharactersCounter;

  @override
  State<PJTextField> createState() => _PJTextFieldState();
}

class _PJTextFieldState extends State<PJTextField> {
  bool hasError = false;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (widget.label case final label?) ...[
        PJSarabunText.bodyCopyDefault(
          label,
          color: hasError ? context.pjColors.redBase : null,
          fontWeight: hasError ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
        ),
        PJGap.xxs(),
      ],
      Semantics(
        identifier: widget.semanticsIdentifier,
        child: TextFormField(
          onTapOutside: (_) => widget.focusNode?.unfocus(),
          controller: widget.controller,
          initialValue: widget.initialValue,
          enabled: widget.enabled,
          textAlignVertical: TextAlignVertical.center,
          focusNode: widget.focusNode,
          style: TextStyle(
            fontSize: PJTextSize.bodyCopyDefault.size,
            height: PJTextSize.bodyCopyDefault.lineHeight,
            fontFamily: PJFont.sarabun.fontFamily,
            fontWeight: PJSarabunFontWeight.regular.weight,
          ),
          decoration: InputDecoration(
            prefix: Padding(padding: EdgeInsets.only(left: PJPaddingValue.s.value)),
            contentPadding: EdgeInsets.fromLTRB(0, 0, PJPaddingValue.s.value, PJPaddingValue.xs.value),
            hintText: widget.hint,
            helperText: widget.helperText ?? '',
            counterText: _getCounterText(),
            suffix: widget.suffix,
            suffixIcon: widget.suffixIcon,
            suffixIconConstraints: BoxConstraints(minHeight: PJIconSize.l.size, minWidth: PJIconSize.l.size),
            hintStyle: TextStyle(
              fontSize: PJTextSize.bodyCopyDefault.size,
              height: PJTextSize.bodyCopyDefault.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
              color: context.pjColors.black500,
            ),
            errorStyle: TextStyle(
              fontSize: PJTextSize.bodyCopySmall.size,
              height: PJTextSize.bodyCopySmall.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
              color: context.pjColors.redBase,
            ),
            helperStyle: TextStyle(
              fontSize: PJTextSize.bodyCopySmall.size,
              height: PJTextSize.bodyCopySmall.lineHeight,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.regular.weight,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: hasError ? BorderSide(color: context.pjColors.redBase) : BorderSide(color: context.pjColors.black300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: hasError ? BorderSide(color: context.pjColors.redBase) : BorderSide(color: context.pjColors.black300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: hasError ? BorderSide(color: context.pjColors.redBase) : BorderSide(color: context.pjColors.papaGreenBase),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: BorderSide(color: context.pjColors.black300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: hasError ? BorderSide(color: context.pjColors.redBase) : const BorderSide(),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(PJRadius.xxs.value),
              borderSide: hasError ? BorderSide(color: context.pjColors.redBase) : const BorderSide(),
            ),
            helperMaxLines: 2,
            errorMaxLines: 2,
            filled: !widget.enabled || hasError,
            fillColor: _getFillColor(),
          ),
          autovalidateMode: widget.autoValidateMode ?? AutovalidateMode.onUnfocus,
          autocorrect: widget.autocorrect ?? true,
          textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
          obscureText: widget.obscureText,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: (_) => widget.onFieldSubmitted?.call(),
          keyboardType: widget.keyboardType,
          maxLength: widget.maxLength,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          validator: (value) {
            if (widget.validator != null) {
              final validationString = widget.validator!(value);
              final newHasError = validationString != null;
              if (newHasError != hasError) {
                Future.microtask(() => setState(() => hasError = newHasError));
              }
              return validationString;
            }
            return null;
          },
          inputFormatters: widget.inputFormatters,
        ),
      ),
    ],
  );

  Color? _getFillColor() {
    if (hasError) {
      return const Color(0xFFF8E9E9);
    }
    return widget.enabled ? null : context.pjColors.black300;
  }

  String? _getCounterText() {
    if (!widget.showCharactersCounter) {
      return '';
    }
    return widget.maxLength == null ? '' : null;
  }
}
