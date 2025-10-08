import 'package:flutter/widgets.dart';
import 'package:visibility_detector/visibility_detector.dart';

enum WidgetVisibility { totallyVisible, partiallyVisible, notVisible }

class PJVisibilityDetector extends StatefulWidget {
  const PJVisibilityDetector({required this.visibilityKey, required this.onVisibilityChanged, required this.child, super.key});

  final String visibilityKey;
  final void Function(WidgetVisibility widgetVisibility) onVisibilityChanged;
  final Widget child;

  @override
  State<PJVisibilityDetector> createState() => _PJVisibilityDetectorState();
}

class _PJVisibilityDetectorState extends State<PJVisibilityDetector> {
  late final Key visibilityKey;

  @override
  void initState() {
    visibilityKey = Key(widget.visibilityKey);
    super.initState();
  }

  @override
  Widget build(BuildContext context) => VisibilityDetector(
    key: visibilityKey,
    onVisibilityChanged: (info) {
      switch (info.visibleFraction) {
        case 1:
          widget.onVisibilityChanged(WidgetVisibility.totallyVisible);
        case 0:
          widget.onVisibilityChanged(WidgetVisibility.notVisible);
        default:
          widget.onVisibilityChanged(WidgetVisibility.partiallyVisible);
      }
    },
    child: widget.child,
  );

  @override
  void dispose() {
    VisibilityDetectorController.instance.forget(visibilityKey);
    super.dispose();
  }
}
