enum PJGapValue {
  xxxxs(2),
  xxxs(4),
  xxs(8),
  xs(12),
  s(16),
  m(24),
  xm(28),
  l(32),
  xl(40),
  xxl(48),
  xxxl(56);

  const PJGapValue(this.value);
  final double value;
}
