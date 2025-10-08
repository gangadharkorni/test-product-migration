import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class ProductDetailsContent<T> extends StatelessWidget {
  const ProductDetailsContent({required this.label, required this.items, required this.itemTextBuilder, super.key});

  final String label;
  final List<T> items;
  final String Function(T) itemTextBuilder;

  @override
  Widget build(BuildContext context) => PJRichText(
    spans: [
      PJSpan('$label ', style: PJTextStyle.sarabunBodyCopyDefault(fontWeight: PJSarabunFontWeight.bold)),
      ...formatText(items, itemTextBuilder),
    ],
  );

  List<PJSpan> formatText(List<T> items, String Function(T) getText) => items.asMap().entries.map((entry) {
    final index = entry.key;
    final item = entry.value;
    final isLast = index == items.length - 1;
    return PJSpan(isLast ? getText(item) : '${getText(item)}, ', style: PJTextStyle.sarabunBodyCopyDefault());
  }).toList();
}
