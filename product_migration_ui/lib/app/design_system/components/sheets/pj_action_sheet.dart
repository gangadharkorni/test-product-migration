import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJSheetAction<T> {
  const PJSheetAction({required this.title, this.subtitle, this.key, this.trailing, this.top});

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? top;
  final T? key;
}

Future<T?> showPJActionSheet<T>(BuildContext context, {required String title, required List<PJSheetAction<T>> actions}) =>
    showModalBottomSheet<T?>(
      context: context,
      builder: (_) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PJGap.m(),
              PJPappaSansText.h3(title, fontWeight: FontWeight.normal),
              PJGap.m(),
              ...actions.map(
                (action) => PJActionSheetListTile(
                  title: action.title,
                  subtitle: action.subtitle,
                  trailing: action.trailing,
                  top: action.top,
                  contentPadding: PJPaddingValue.s.value,
                  onTap: () => Navigator.of(context).pop(action.key),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierColor: Colors.transparent.withValues(alpha: 0.3),
    );
