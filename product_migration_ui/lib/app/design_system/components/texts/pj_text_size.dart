enum PJTextSize {
  caption(10, 1.2),
  legalese(12, 1.16),
  bodyCopySmall(12, 1.16),
  bodyCopyDefault(14, 1.14),
  bodyCopyLarge(16, 1.12),
  h5(18, 1.11),
  h4(20, 1.1),
  h3(24, 1.08),
  h2(28, 1.07),
  h1(32, 1.06),
  displayMedium(36, 1.06),
  displayLarge(40, 1.1),
  displayExtraLarge(58, 0.97),
  displayHuge(80, 0);

  const PJTextSize(this.size, this.lineHeight);
  final double size;
  final double lineHeight;
}
