import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJLockedFeaturedCard extends StatelessWidget {
  const PJLockedFeaturedCard({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.onPressed,
    required this.buttonText,
    this.tag,
    super.key,
  });

  final String name;
  final String description;
  final String imageUrl;
  final VoidCallback onPressed;
  final String buttonText;
  final String? tag;

  @override
  Widget build(BuildContext context) => PJCard(
    backgroundColor: context.pjColors.doughieBase,
    borderColor: context.pjColors.papaGreenBase,
    child: Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(PJPaddingValue.xs.value),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 139),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (tag case final tag? when tag.isNotEmpty) ...[PJTag(tag, color: PJTagColor.gray), PJGap.xxxs()],
                      PJPappaSansText.h4(
                        name.toUpperCase(),
                        fontWeight: FontWeight.w500,
                        color: context.pjColors.papaGreenBase,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      PJGap.xxxs(),
                      PJSarabunText.bodyCopyDefault(description, maxLines: tag.isNotNullNorEmpty ? 3 : 4, overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      PJFilledButton.small(buttonText, onPressed: onPressed),
                    ],
                  ),
                ),
              ),
              PJGap.m(),
              DecoratedBox(
                decoration: BoxDecoration(borderRadius: BorderRadius.all(PJRadius.xs.value)),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(PJRadius.xs.value),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(height: 136, width: 124, color: Colors.black.withValues(alpha: 0.15)),
                      const PJIcon(PJAssetIcon.lock, color: Colors.white, iconSize: PJIconSize.xxxxl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
