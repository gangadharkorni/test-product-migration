import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_image.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

Future<T?> showPJDialog<T>(
  BuildContext context, {
  required Widget content,
  PJAssetImage? assetImage,
  String? networkImage,
  PJIcon? icon,
  String? title,
  List<Widget> actions = const [],
}) => showDialog<T>(
  context: context,
  builder: (context) => Dialog(
    insetPadding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(PJRadius.s.value)),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (assetImage != null)
          Stack(
            alignment: Alignment.topRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(topLeft: PJRadius.s.value, topRight: PJRadius.s.value),
                child: PJImage(key: const ValueKey('asset-image'), assetImage),
              ),
              Padding(
                padding: EdgeInsets.all(PJPaddingValue.xxs.value),
                child: PJCloseButton(onTap: Navigator.of(context).pop),
              ),
            ],
          ),
        if (networkImage != null)
          Stack(
            alignment: Alignment.topRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(topLeft: PJRadius.s.value, topRight: PJRadius.s.value),
              ),
              Padding(
                padding: EdgeInsets.all(PJPaddingValue.xxs.value),
                child: PJCloseButton(onTap: Navigator.of(context).pop),
              ),
            ],
          ),
        if (assetImage == null && networkImage == null)
          Align(
            alignment: Alignment.centerRight,
            child: PJIconButton(icon: const PJIcon(PJAssetIcon.close), onPressed: Navigator.of(context).pop),
          )
        else
          PJGap.m(),
        if (icon != null) ...[icon, PJGap.s()],
        if (title != null) ...[PJPappaSansText.h3(title.toUpperCase(), textAlign: TextAlign.center), PJGap.xs()],
        Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
          child: content,
        ),
        if (actions.isNotEmpty) ...[
          PJGap.s(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxxs.value),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, spacing: PJPaddingValue.xs.value, children: actions),
          ),
        ],
        PJGap.m(),
      ],
    ),
  ),
  useRootNavigator: false,
);
