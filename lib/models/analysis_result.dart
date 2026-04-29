enum RecommendationType { small, bulk }

class AnalysisResult {
  final double trueUnitPrice; // Price per 100g/ml
  final RecommendationType recommendationType;
  final String recommendationReason;

  AnalysisResult({
    required this.trueUnitPrice,
    required this.recommendationType,
    required this.recommendationReason,
  });
}
