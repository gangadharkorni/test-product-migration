import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

// ignore: avoid_positional_boolean_parameters
typedef TabBuilder = Widget Function(int index, bool isSelected);

class PJTabBar extends StatefulWidget {
  const PJTabBar({
    this.tabs,
    this.tabBuilder,
    this.numberOfTabs,
    this.tabController,
    super.key,
    this.initialIndex = 0,
    this.isScrollable = true,
    this.onTap,
    this.tabAlignment,
    this.tabIndicatorSize = TabBarIndicatorSize.label,
    this.tabHeight,
    this.backgroundColor,
    this.dividerColor,
  }) : assert((tabs != null) != (tabBuilder != null), 'Provide either tabs or tabBuilder, but not both or neither'),
       assert(tabBuilder == null || (numberOfTabs != null), 'numberOfTabs must be provided when using tabBuilder');

  final List<String>? tabs;
  final TabBuilder? tabBuilder;
  final int? numberOfTabs;
  final TabController? tabController;
  final int initialIndex;
  final bool isScrollable;
  final void Function(int)? onTap;
  final TabBarIndicatorSize? tabIndicatorSize;
  final double? tabHeight;
  final TabAlignment? tabAlignment;
  final Color? backgroundColor;
  final Color? dividerColor;

  @override
  State<PJTabBar> createState() => _PJTabBarState();
}

class _PJTabBarState extends State<PJTabBar> with TickerProviderStateMixin {
  late TabController tabController;
  late List<String> tabs;

  int get tabLength => widget.tabs?.length ?? widget.numberOfTabs ?? 0;

  @override
  void initState() {
    super.initState();
    tabController = widget.tabController ?? TabController(initialIndex: widget.initialIndex, length: tabLength, vsync: this);
    tabs = widget.tabs ?? [];

    tabController.addListener(_handleTabSelection);

    if (tabs.isNotEmpty) {
      _updateTabLabels();
    }
  }

  @override
  void didUpdateWidget(covariant PJTabBar oldWidget) {
    if (oldWidget.tabs != widget.tabs) {
      _updateTabLabels();
    }
    super.didUpdateWidget(oldWidget);
  }

  void _handleTabSelection() {
    if (tabController.indexIsChanging || tabController.animation?.value == tabController.index) {
      setState(() {
        if (tabs.isNotEmpty) {
          _updateTabLabels();
        }
      });
    }
  }

  void _updateTabLabels() {
    final widgetTabs = widget.tabs;
    if (widgetTabs == null || widgetTabs.isEmpty) {
      return;
    }

    final selectedTab = widgetTabs[tabController.index];
    tabs = widgetTabs.map((tab) => tab == selectedTab ? tab.toUpperCase() : tab).toList();
  }

  @override
  void dispose() {
    tabController.removeListener(_handleTabSelection);
    if (widget.tabController == null) {
      tabController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: widget.backgroundColor ?? Colors.transparent,
    child: TabBar(
      dividerColor: widget.dividerColor,
      tabAlignment: widget.tabAlignment,
      controller: tabController,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(width: PJBorderWidth.m.value, color: context.pjColors.papaGreenBase),
        borderRadius: BorderRadius.all(PJRadius.xs.value),
      ),
      labelColor: context.pjColors.papaGreenBase,
      labelStyle: TextStyle(
        fontFamily: PJFont.papaSans.fontFamily,
        fontSize: PJTextSize.h4.size,
        height: PJTextSize.bodyCopyLarge.lineHeight,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: PJFont.sarabun.fontFamily,
        fontWeight: PJSarabunFontWeight.regular.weight,
        fontSize: PJTextSize.bodyCopyDefault.size,
        height: PJTextSize.bodyCopyLarge.lineHeight,
      ),
      tabs: tabs.isNotEmpty
          ? tabs
                .map(
                  (tab) => Tab(
                    height: widget.tabHeight,
                    child: Text(tab, textAlign: TextAlign.center),
                  ),
                )
                .toList()
          : List.generate(widget.numberOfTabs ?? 0, (_) => '')
                .asMap()
                .entries
                .map((tab) => Tab(height: widget.tabHeight, child: widget.tabBuilder!(tab.key, tabController.index == tab.key)))
                .toList(),
      isScrollable: widget.isScrollable,
      onTap: widget.onTap,
      indicatorSize: widget.tabIndicatorSize,
      indicatorPadding: EdgeInsets.only(bottom: PJPaddingValue.xxs.value),
      labelPadding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value),
    ),
  );
}
