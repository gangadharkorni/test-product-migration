import 'dart:ui';

enum PJRadius {
  xxxxs(Radius.circular(2)),
  xxxs(Radius.circular(4)),
  xxs(Radius.circular(8)),
  xs(Radius.circular(12)),
  s(Radius.circular(16)),
  m(Radius.circular(24)),
  l(Radius.circular(36)),
  xl(Radius.circular(48));

  const PJRadius(this.value);

  final Radius value;
}
