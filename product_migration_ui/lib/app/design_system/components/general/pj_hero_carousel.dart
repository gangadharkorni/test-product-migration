import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PJHeroCarousel extends StatefulWidget {
  const PJHeroCarousel({required this.children, required this.onTap, super.key});

  final List<PJHeroCard> children;
  final void Function(int) onTap;

  @override
  State<PJHeroCarousel> createState() => _PJHeroCarouselState();
}

class _PJHeroCarouselState extends State<PJHeroCarousel> with TickerProviderStateMixin {
  late CarouselController _carouselController;
  int activeIndex = 0;

  bool get hasSingleHero => widget.children.length == 1;

  @override
  void initState() {
    _carouselController = CarouselController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _carouselController.addListener(() {
        final width = MediaQuery.sizeOf(context).width * 0.6;
        final position = _carouselController.position;
        if (position.hasPixels && width > 0) {
          final index = (position.pixels / width).round();
          setState(() => activeIndex = index);
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxHeight: hasSingleHero ? 390 : 410),
    child: Column(
      children: [
        Expanded(
          child: CarouselView(
            controller: _carouselController,
            itemExtent: hasSingleHero ? MediaQuery.sizeOf(context).width : 290,
            shrinkExtent: 290,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.s.value)),
            padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xs.value),
            onTap: widget.onTap,
            children: widget.children,
          ),
        ),
        if (!hasSingleHero) ...[
          PJGap.s(),
          AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: widget.children.length,
            effect: ExpandingDotsEffect(
              activeDotColor: context.pjColors.papaGreenBase,
              dotColor: context.pjColors.black300,
              expansionFactor: 10,
              dotHeight: 8,
              dotWidth: 8,
            ),
          ),
        ],
      ],
    ),
  );
}
