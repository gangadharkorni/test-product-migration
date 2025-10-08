import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJInputGroup extends StatefulWidget {
  const PJInputGroup({
    required this.buttonText,
    required this.onButtonPressed,
    super.key,
    this.validator,
    this.onChanged,
    this.isButtonEnabled = true,
    this.enabled = true,
    this.label,
    this.hint,
    this.formatter,
    this.maxLength,
    this.clearOnButtonPress = false,
  });

  final String buttonText;
  final Function(String) onButtonPressed;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final bool isButtonEnabled;
  final bool enabled;
  final String? label;
  final String? hint;
  final TextInputFormatter? formatter;
  final int? maxLength;
  final bool clearOnButtonPress;

  @override
  State<PJInputGroup> createState() => _PJInputGroupState();
}

class _PJInputGroupState extends State<PJInputGroup> {
  bool isEmpty = true;
  bool hasError = false;

  late final TextEditingController controller;
  late final FocusNode focusNode;
  late TextInputFormatter? formatter;

  @override
  void initState() {
    controller = TextEditingController();
    focusNode = FocusNode();
    formatter = widget.formatter;
    controller.addListener(() {
      final text = controller.text;
      isEmpty = text.isEmpty;
      if (widget.validator != null) {
        hasError = widget.validator!(text) != null;
      }
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PJTextField(
    controller: controller,
    onChanged: (value) {
      if (value == '') {
        focusNode.unfocus();
      }
      widget.onChanged?.call(value);
    },
    validator: widget.validator,
    enabled: widget.enabled,
    focusNode: focusNode,
    suffixIcon: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 46),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.horizontal(right: PJRadius.xxs.value),
          border: Border(
            top: BorderSide(color: _getButtonBorderColor(), strokeAlign: BorderSide.strokeAlignCenter),
            right: BorderSide(color: _getButtonBorderColor(), strokeAlign: BorderSide.strokeAlignCenter),
            bottom: BorderSide(color: _getButtonBorderColor(), strokeAlign: BorderSide.strokeAlignCenter),
          ),
        ),
        child: FilledButton(
          onPressed: (isEmpty || !widget.isButtonEnabled || hasError)
              ? null
              : () {
                  focusNode.unfocus();
                  widget.onButtonPressed(controller.text);
                  if (widget.clearOnButtonPress) {
                    controller.clear();
                    controller.selection = const TextSelection.collapsed(offset: 0);
                  }
                },
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.horizontal(right: PJRadius.xxs.value)),
            textStyle: TextStyle(
              fontSize: PJTextSize.bodyCopyDefault.size,
              fontFamily: PJFont.sarabun.fontFamily,
              fontWeight: PJSarabunFontWeight.bold.weight,
              height: 1,
              color: context.pjColors.black50,
            ),
            disabledBackgroundColor: context.pjColors.black300,
            disabledForegroundColor: context.pjColors.black500,
          ),
          child: Text(widget.buttonText),
        ),
      ),
    ),
    label: widget.label,
    hint: widget.hint,
    inputFormatters: [if (formatter != null) formatter!],
    maxLength: widget.maxLength,
  );

  Color _getButtonBorderColor() {
    if (hasError) {
      return context.pjColors.redBase;
    }
    if (focusNode.hasFocus) {
      return context.pjColors.papaGreenBase;
    }
    if (isEmpty) {
      return context.pjColors.black300;
    }
    return widget.enabled ? context.pjColors.papaGreenBase : context.pjColors.black300;
  }
}
