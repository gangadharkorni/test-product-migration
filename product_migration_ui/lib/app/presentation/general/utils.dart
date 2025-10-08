import 'package:flutter/widgets.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

extension BuildContextExt on BuildContext {
  void showLoading() => loaderOverlay.show(widgetBuilder: (progress) => const Center(child: PJLoadingIndicator()));

  void hideLoading() => loaderOverlay.hide();
}
