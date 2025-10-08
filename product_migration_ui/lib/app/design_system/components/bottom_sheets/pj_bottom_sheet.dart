import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

Future<void> showPJBottomSheet(
  BuildContext context, {
  required Widget content,
  Widget? header,
  String? title,
  bool showDragHandle = false,
}) => showModalBottomSheet(
  context: context,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: PJRadius.s.value)),
  useSafeArea: true,
  isScrollControlled: true,
  builder: (context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (header != null)
        header
      else ...[
        PJGap.xxs(),
        if (showDragHandle) const Align(child: PJDragHandle()),
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: EdgeInsets.only(right: PJPaddingValue.xxs.value),
            child: PJIconButton(icon: const PJIcon(PJAssetIcon.close), onPressed: Navigator.of(context).pop),
          ),
        ),
      ],
      if (title != null) PJPappaSansText.h1(title.toUpperCase(), textAlign: TextAlign.center),
      content,
    ],
  ),
);
