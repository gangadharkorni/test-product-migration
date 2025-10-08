import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJMenuSectionCard extends StatelessWidget {
  const PJMenuSectionCard({required this.image, required this.title, required this.onTap, super.key});

  final String image;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => PJBounceable(
    onTap: onTap,
    child: SizedBox(
      width: 166,
      child: ClipRRect(
        borderRadius: BorderRadius.all(PJRadius.xs.value),
        child: ColoredBox(
          color: context.pjColors.doughieBase,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.xxs.value, vertical: PJPaddingValue.xs.value),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [PJPappaSansText.h5(title.toUpperCase(), fontWeight: FontWeight.w500, color: context.pjColors.papaGreenBase)],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
