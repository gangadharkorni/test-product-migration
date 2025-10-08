import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:skeletonizer/skeletonizer.dart';

enum PJIconSize {
  /// 6
  xxxs(6),

  /// 8
  xxs(8),

  /// 12
  xs(12),

  /// 16
  s(16),

  /// 20
  m(20),

  /// 24
  l(24),

  /// 28
  xl(28),

  /// 32
  xxl(32),

  /// 40
  xxxl(40),

  /// 64
  xxxxl(64),

  /// 128
  xxxxxl(128);

  const PJIconSize(this.size);
  final double size;
}

class PJIcon extends StatelessWidget {
  const PJIcon(this.icon, {super.key, this.color, this.iconSize, this.fit = BoxFit.contain});

  final PJAssetIcon icon;
  final Color? color;
  final PJIconSize? iconSize;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => Skeleton.replace(
    child: SvgPicture.asset(
      icon.path,
      colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
      height: iconSize?.size,
      width: iconSize?.size,
      fit: fit,
    ),
  );
}
