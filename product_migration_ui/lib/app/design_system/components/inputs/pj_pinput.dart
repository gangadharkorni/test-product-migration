import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:pinput/pinput.dart';

class PJPinput extends StatelessWidget {
  const PJPinput({
    required this.length,
    this.pinController,
    super.key,
    this.keyboardType = TextInputType.number,
    this.onChanged,
    this.closeKeyboardWhenCompleted = true,
    this.onClipboardFound,
    this.focusNode,
    this.onCompleted,
  });

  final int length;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool closeKeyboardWhenCompleted;
  final ValueChanged<String>? onClipboardFound;
  final TextEditingController? pinController;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) => Pinput(
    controller: pinController,
    length: length,
    defaultPinTheme: PinTheme(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(),
      textStyle: TextStyle(fontSize: PJTextSize.bodyCopyLarge.size, fontFamily: PJFont.sarabun.fontFamily, height: 1),
    ),
    cursor: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 1,
          decoration: BoxDecoration(color: context.pjColors.papaGreenBase, borderRadius: BorderRadius.all(PJRadius.xxs.value)),
        ),
      ],
    ),
    preFilledWidget: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 1,
          decoration: BoxDecoration(color: context.pjColors.black700, borderRadius: BorderRadius.all(PJRadius.xxs.value)),
        ),
      ],
    ),
    onChanged: onChanged,
    closeKeyboardWhenCompleted: closeKeyboardWhenCompleted,
    onClipboardFound: onClipboardFound,
    onCompleted: onCompleted,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
  );
}
