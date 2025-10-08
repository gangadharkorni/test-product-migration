import 'package:flutter/material.dart';

class PJCarousel extends StatefulWidget {
  const PJCarousel({required this.children, super.key});

  final List<Widget> children;

  @override
  State<PJCarousel> createState() => _PJCarouselState();
}

class _PJCarouselState extends State<PJCarousel> with TickerProviderStateMixin {
  late PageController _pageViewController;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _tabController = TabController(length: widget.children.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: PageView(controller: _pageViewController, onPageChanged: _handlePageViewChanged, children: widget.children),
      ),
      TabPageSelector(
        controller: _tabController,
        color: Colors.grey[300],
        selectedColor: Theme.of(context).colorScheme.primary,
        borderStyle: BorderStyle.none,
        indicatorSize: 8,
      ),
    ],
  );

  void _handlePageViewChanged(int currentPageIndex) {
    setState(() {
      _tabController.index = currentPageIndex;
    });
  }
}
