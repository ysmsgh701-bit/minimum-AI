import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculator_viewmodel.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalculatorViewModel>();

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('사용자 설정'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              '가구원 수 설정',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '가구원 수에 따라 AI가 최적의 상품 용량을 추천해 드립니다.',
              style: TextStyle(color: CupertinoColors.secondaryLabel),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGroupedBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${viewModel.userProfile.householdSize}인 가구'),
                  CupertinoStepper(
                    value: viewModel.userProfile.householdSize,
                    min: 1,
                    max: 10,
                    onChanged: (val) => viewModel.updateHouseholdSize(val),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Simple Stepper wrapper for Cupertino
class CupertinoStepper extends StatelessWidget {
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  const CupertinoStepper({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: value > min ? () => onChanged(value - 1) : null,
          child: const Icon(CupertinoIcons.minus_circle),
        ),
        const SizedBox(width: 8),
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: value < max ? () => onChanged(value + 1) : null,
          child: const Icon(CupertinoIcons.plus_circle),
        ),
      ],
    );
  }
}
