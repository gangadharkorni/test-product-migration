import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';

class PJRichText extends StatelessWidget {
  const PJRichText({required this.spans, this.textAlign, super.key});

  final List<PJSpan> spans;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: spans
          .toList()
          .map((span) => TextSpan(text: span.text, style: span.style, recognizer: TapGestureRecognizer()..onTap = span.onTap))
          .toList(),
    ),
    textAlign: textAlign,
  );
}

class PJSpan {
  PJSpan(this.text, {required this.style, this.onTap});

  final String text;
  final PJTextStyle? style;
  final VoidCallback? onTap;
}
