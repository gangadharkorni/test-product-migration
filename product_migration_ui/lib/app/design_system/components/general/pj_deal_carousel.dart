import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/buttons/pj_view_all_button.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDealCarousel extends StatefulWidget {
  const PJDealCarousel({required this.deals, required this.viewAllOnPressed, required this.viewAllText, super.key});

  final List<PJDealCard> deals;
  final VoidCallback? viewAllOnPressed;
  final String viewAllText;

  @override
  State<PJDealCarousel> createState() => _PJDealCarouselState();
}

class _PJDealCarouselState extends State<PJDealCarousel> {
  late final CarouselController _carouselController;

  @override
  void initState() {
    _carouselController = CarouselController();
    super.initState();
  }

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value),
      child: IntrinsicHeight(
        child: Row(
          spacing: PJPaddingValue.xxs.value,
          children: [
            ...widget.deals,
            if (widget.viewAllOnPressed != null)
              PJViewAllButton(viewAllText: widget.viewAllText, viewAllOnPressed: widget.viewAllOnPressed),
          ],
        ),
      ),
    ),
  );
}
