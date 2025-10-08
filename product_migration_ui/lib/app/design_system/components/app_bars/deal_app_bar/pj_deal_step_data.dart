class PJDealStepData {
  const PJDealStepData({
    required this.bubbleText,
    required this.isCurrentStep,
    required this.description,
    this.imageUrl,
    this.showMore = false,
    this.hasUpdatedStep = false,
  });

  final String bubbleText;
  final bool isCurrentStep;
  final String description;
  final String? imageUrl;
  final bool showMore;
  final bool hasUpdatedStep;
}
