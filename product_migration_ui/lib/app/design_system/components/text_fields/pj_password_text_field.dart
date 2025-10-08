import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJPasswordTextField extends StatefulWidget {
  const PJPasswordTextField({
    super.key,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.maxLength,
    this.inputFormatters,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.autoValidateMode,
  });

  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final bool enabled;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function()? onFieldSubmitted;
  final AutovalidateMode? autoValidateMode;

  @override
  State<PJPasswordTextField> createState() => _PJPasswordTextFieldState();
}

class _PJPasswordTextFieldState extends State<PJPasswordTextField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) => PJTextField(
    initialValue: widget.initialValue,
    enabled: widget.enabled,
    label: widget.label,
    hint: widget.hint,
    helperText: widget.helperText,
    autoValidateMode: widget.autoValidateMode,
    suffixIcon: GestureDetector(
      onTap: () => setState(() => obscureText = !obscureText),
      child: Padding(
        padding: EdgeInsets.only(right: PJPaddingValue.xs.value),
        child: PJIcon(
          obscureText ? PJAssetIcon.eyeUnlocked : PJAssetIcon.eyeLocked,
          iconSize: PJIconSize.s,
          color: context.pjColors.black500,
        ),
      ),
    ),
    obscureText: obscureText,
    onChanged: widget.onChanged,
    validator: widget.validator,
    textInputAction: widget.textInputAction,
    onFieldSubmitted: widget.onFieldSubmitted,
  );
}
