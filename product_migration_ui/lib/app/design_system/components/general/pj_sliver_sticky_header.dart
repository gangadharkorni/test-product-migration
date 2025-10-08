import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';

class PJSliverStickyHeader extends StatelessWidget {
  const PJSliverStickyHeader({required this.header, this.sliver, this.overlapsContent = false, this.sticky = true, super.key});

  final Widget header;
  final Widget? sliver;
  final bool overlapsContent;
  final bool sticky;

  @override
  Widget build(BuildContext context) =>
      SliverStickyHeader(header: header, sliver: sliver, overlapsContent: overlapsContent, sticky: sticky);
}
