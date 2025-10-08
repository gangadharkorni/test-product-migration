import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJTabView extends StatefulWidget {
  const PJTabView({
    required this.views,
    this.tabs,
    super.key,
    this.tabBuilder,
    this.numberOfTabs,
    this.tabController,
    this.initialIndex = 0,
    this.isScrollable = false,
    this.onTap,
    this.tabIndicatorSize = TabBarIndicatorSize.tab,
    this.tabBackgroundColor,
  }) : assert(tabBuilder == null || (numberOfTabs == views.length), 'numberOfTabs must be equal to views length when using tabBuilder'),
       assert(tabs == null || tabs.length == views.length, 'tabs length must be equal to views length');

  final TabController? tabController;
  final int initialIndex;
  final List<String>? tabs;
  final List<Widget> views;
  final TabBuilder? tabBuilder;
  final int? numberOfTabs;
  final bool isScrollable;
  final void Function(int)? onTap;
  final TabBarIndicatorSize tabIndicatorSize;
  final Color? tabBackgroundColor;

  @override
  State<PJTabView> createState() => _PJTabViewState();
}

class _PJTabViewState extends State<PJTabView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  int get tabLength => widget.tabs?.length ?? widget.numberOfTabs ?? 0;

  @override
  void initState() {
    _tabController = widget.tabController ?? TabController(length: tabLength, initialIndex: widget.initialIndex, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      PJTabBar(
        tabController: _tabController,
        initialIndex: widget.initialIndex,
        tabs: widget.tabs,
        tabBuilder: widget.tabBuilder,
        numberOfTabs: widget.numberOfTabs,
        isScrollable: widget.isScrollable,
        onTap: widget.onTap,
        tabIndicatorSize: widget.tabIndicatorSize,
        backgroundColor: widget.tabBackgroundColor,
      ),
      Expanded(
        child: PJTabBarView(tabController: _tabController, views: widget.views),
      ),
    ],
  );
}
