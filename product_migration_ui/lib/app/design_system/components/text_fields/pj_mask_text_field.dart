import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:papa_johns/app/design_system/components/components.dart';

class PJMaskTextField extends StatefulWidget {
  const PJMaskTextField({
    required this.mask,
    super.key,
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
    this.keyboardType,
    this.suffixIcon,
    this.controller,
    this.onFieldSubmitted,
    this.textInputAction,
    this.semanticsIdentifier,
  });

  final MaskTextInputFormatter mask;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final bool enabled;
  final int? maxLength;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final void Function()? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final String? semanticsIdentifier;

  @override
  State<PJMaskTextField> createState() => _PJMaskTextFieldState();
}

class _PJMaskTextFieldState extends State<PJMaskTextField> {
  late MaskTextInputFormatter mask;

  @override
  void initState() {
    super.initState();
    mask = widget.mask;
  }

  @override
  Widget build(BuildContext context) => PJTextField(
    initialValue: widget.initialValue,
    enabled: widget.enabled,
    label: widget.label,
    hint: widget.hint,
    helperText: widget.helperText,
    suffixIcon: widget.suffixIcon,
    inputFormatters: [mask],
    obscureText: widget.obscureText,
    keyboardType: widget.keyboardType,
    onChanged: widget.onChanged,
    validator: widget.validator,
    controller: widget.controller,
    maxLength: widget.maxLength,
    onFieldSubmitted: widget.onFieldSubmitted,
    textInputAction: widget.textInputAction,
    semanticsIdentifier: widget.semanticsIdentifier,
  );
}
