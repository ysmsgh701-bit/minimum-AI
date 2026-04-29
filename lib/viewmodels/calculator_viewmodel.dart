import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import '../models/analysis_result.dart';
import '../utils/calculator_service.dart';

class CalculatorViewModel extends ChangeNotifier {
  UserProfile _userProfile = UserProfile(householdSize: 1);
  AnalysisResult? _lastResult;
  bool _isAnalyzing = false;

  UserProfile get userProfile => _userProfile;
  AnalysisResult? get lastResult => _lastResult;
  bool get isAnalyzing => _isAnalyzing;

  void updateHouseholdSize(int size) {
    _userProfile = UserProfile(householdSize: size);
    notifyListeners();
  }

  Future<void> analyzeProduct(Product product) async {
    _isAnalyzing = true;
    notifyListeners();

    // Simulate some "AI" processing time
    await Future.delayed(const Duration(milliseconds: 800));

    _lastResult = CalculatorService.analyzeOptimalSizing(
      user: _userProfile,
      product: product,
    );

    _isAnalyzing = false;
    notifyListeners();
  }

  void clearResult() {
    _lastResult = null;
    notifyListeners();
  }
}
