import 'package:flutter/material.dart';

class PJBounceable extends StatefulWidget {
  const PJBounceable({
    required this.child,
    this.onTap,
    this.scaleFactor = 0.85,
    this.duration = Durations.short2,
    this.curve = Curves.easeOut,
    super.key,
  }) : assert(scaleFactor >= 0 && scaleFactor <= 1, 'scaleFactor should be a value between 0.0 and 1.0');

  final Widget child;
  final VoidCallback? onTap;
  final double scaleFactor;
  final Duration duration;
  final Curve curve;

  @override
  State<PJBounceable> createState() => _PJBounceableState();
}

class _PJBounceableState extends State<PJBounceable> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      value: 1,
      lowerBound: widget.scaleFactor,
      reverseDuration: widget.duration,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(parent: _animationController, curve: widget.curve);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    await _animationController.reverse();
    await _animationController.forward();
    widget.onTap?.call();
  }

  void _onTapDown() => _animationController.reverse();

  void _onTapUp() => _animationController.forward();

  void _onTapCancel() => _animationController.forward();

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: widget.onTap == null ? null : _onTap,
    onTapDown: widget.onTap == null ? null : (_) => _onTapDown,
    onTapUp: widget.onTap == null ? null : (_) => _onTapUp,
    onTapCancel: widget.onTap == null ? null : _onTapCancel,
    child: ScaleTransition(scale: _animation, child: widget.child),
  );
}
