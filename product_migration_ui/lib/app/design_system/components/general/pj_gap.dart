import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:papa_johns/app/design_system/tokens/pj_gap_value.dart';

class PJGap extends StatelessWidget {
  const PJGap._(this.gap);

  /// 2
  factory PJGap.xxxxs() => const PJGap._(PJGapValue.xxxxs);

  /// 4
  factory PJGap.xxxs() => const PJGap._(PJGapValue.xxxs);

  /// 8
  factory PJGap.xxs() => const PJGap._(PJGapValue.xxs);

  /// 12
  factory PJGap.xs() => const PJGap._(PJGapValue.xs);

  /// 16
  factory PJGap.s() => const PJGap._(PJGapValue.s);

  /// 24
  factory PJGap.m() => const PJGap._(PJGapValue.m);

  /// 28
  factory PJGap.xm() => const PJGap._(PJGapValue.m);

  /// 32
  factory PJGap.l() => const PJGap._(PJGapValue.l);

  /// 40
  factory PJGap.xl() => const PJGap._(PJGapValue.xl);

  /// 48
  factory PJGap.xxl() => const PJGap._(PJGapValue.xxl);

  /// 56
  factory PJGap.xxxl() => const PJGap._(PJGapValue.xxxl);

  final PJGapValue gap;

  @override
  Widget build(BuildContext context) => Gap(gap.value);
}
