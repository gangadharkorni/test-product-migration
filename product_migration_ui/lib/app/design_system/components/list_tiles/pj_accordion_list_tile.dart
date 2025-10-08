import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJAccordionListTile extends StatefulWidget {
  const PJAccordionListTile({
    required this.title,
    required this.expandedText,
    required this.colorVariation,
    this.showDivider = true,
    super.key,
  });

  final String title;
  final String expandedText;
  final AccordionColorVariation colorVariation;
  final bool showDivider;

  @override
  State<PJAccordionListTile> createState() => _PJAccordionListTileState();
}

class _PJAccordionListTileState extends State<PJAccordionListTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      ExpansionTile(
        title: PJSarabunText.bodyCopyDefault(
          widget.title,
          color: _getTitleColor(widget.colorVariation, context),
          fontWeight: _isExpanded ? PJSarabunFontWeight.bold : PJSarabunFontWeight.regular,
        ),
        onExpansionChanged: (expanded) {
          setState(() => _isExpanded = expanded);
        },
        expandedAlignment: Alignment.topLeft,
        tilePadding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value),
        shape: const Border(),
        iconColor: _getTitleColor(widget.colorVariation, context),
        collapsedIconColor: _getTitleColor(widget.colorVariation, context),
        children: [
          Padding(
            padding: EdgeInsetsGeometry.fromLTRB(PJPaddingValue.xxs.value, 0, PJPaddingValue.l.value, PJPaddingValue.s.value),
            child: PJSarabunText.bodyCopyDefault(widget.expandedText, color: context.pjColors.black900),
          ),
        ],
      ),
      if (widget.showDivider) const PJDivider(),
    ],
  );
}

Color _getTitleColor(AccordionColorVariation textColorVariation, BuildContext context) {
  switch (textColorVariation) {
    case AccordionColorVariation.black:
      return context.pjColors.black900;
    case AccordionColorVariation.blue:
      return context.pjColors.blueBase;
  }
}

enum AccordionColorVariation { black, blue }
