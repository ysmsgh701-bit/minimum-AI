import '../models/product.dart';
import '../models/user_profile.dart';
import '../models/analysis_result.dart';

class CalculatorService {
  /// Calculates the true unit price per 100 units (g or ml).
  static double calculateTrueUnitPrice(Product product) {
    if (product.totalCapacity == 0) return 0;
    
    // Logic: (Price + Shipping) / Total Capacity * 100
    double totalCost = (product.price + product.shippingFee).toDouble();
    return (totalCost / product.totalCapacity) * 100;
  }

  /// AI-based sizing recommendation logic.
  static AnalysisResult analyzeOptimalSizing({
    required UserProfile user,
    required Product product,
  }) {
    final double trueUnitPrice = calculateTrueUnitPrice(product);
    
    // Simple logic based on category base consumption (units per person per day)
    // Fresh Food: 200g, Daily Necessities: 50g (Arbitrary for MVP)
    double baseConsumption = product.category.toLowerCase().contains('fresh') ? 200.0 : 50.0;
    
    double estimatedConsumptionRate = user.householdSize * baseConsumption;
    double maxUsableAmount = estimatedConsumptionRate * product.shelfLifeDays;
    
    bool isWasteRisk = product.totalCapacity > maxUsableAmount;
    
    RecommendationType type;
    String reason;
    
    if (isWasteRisk) {
      type = RecommendationType.small;
      reason = "${user.householdSize}인 가구의 권장 소비량보다 많아 유통기한 내 소비가 어려울 수 있습니다. 소용량을 추천합니다.";
    } else {
      type = RecommendationType.bulk;
      reason = "유통기한 내 충분히 소비 가능한 양이며, 대용량 구매 시 단위당 가격이 저렴해질 수 있어 추천합니다.";
    }

    return AnalysisResult(
      trueUnitPrice: trueUnitPrice,
      recommendationType: type,
      recommendationReason: reason,
    );
  }
}
