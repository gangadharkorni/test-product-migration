import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJMenuOption {
  PJMenuOption({required this.icon, required this.text, required this.onSelect});

  final Icon? icon;
  final String text;
  final GestureTapCallback onSelect;
}

class PJPopupMenuButton extends StatelessWidget {
  const PJPopupMenuButton({required this.options, super.key});

  final List<PJMenuOption> options;

  @override
  Widget build(BuildContext context) => PopupMenuButton<PJMenuOption>(
    color: Colors.white,
    icon: const Icon(Icons.more_vert),
    menuPadding: EdgeInsets.zero,
    itemBuilder: (context) => options
        .map(
          (option) => PopupMenuItem(
            value: option,
            onTap: () => option.onSelect(),
            child: Row(
              children: [
                if (option.icon != null) ...[option.icon!, PJGap.xs()],
                PJSarabunText.bodyCopyDefault(option.text),
              ],
            ),
          ),
        )
        .toList(),
  );
}
