import 'package:flutter/material.dart';

class PJTabBarView extends StatelessWidget {
  const PJTabBarView({required this.tabController, required this.views, super.key});

  final TabController? tabController;
  final List<Widget> views;

  @override
  Widget build(BuildContext context) =>
      TabBarView(physics: const NeverScrollableScrollPhysics(), controller: tabController, children: views);
}
