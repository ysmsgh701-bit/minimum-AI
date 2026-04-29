import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculator_viewmodel.dart';
import '../models/product.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _shippingController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _shelfLifeController = TextEditingController();
  String _category = 'Fresh Food';

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalculatorViewModel>();

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('GramPick'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.settings),
          onPressed: () => Navigator.of(context).push(
            CupertinoPageRoute(builder: (context) => const SettingsPage()),
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildInputSection(),
            const SizedBox(height: 24),
            CupertinoButton.filled(
              onPressed: viewModel.isAnalyzing ? null : _onAnalyze,
              child: viewModel.isAnalyzing
                  ? const CupertinoActivityIndicator(color: CupertinoColors.white)
                  : const Text('AI 분석 시작'),
            ),
            const SizedBox(height: 24),
            if (viewModel.lastResult != null) _buildResultCard(viewModel),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('상품 정보 입력', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        CupertinoTextField(controller: _nameController, placeholder: '상품명 (예: 우유)'),
        const SizedBox(height: 8),
        CupertinoTextField(controller: _priceController, placeholder: '가격 (원)', keyboardType: TextInputType.number),
        const SizedBox(height: 8),
        CupertinoTextField(controller: _shippingController, placeholder: '배송비 (원, 없으면 0)', keyboardType: TextInputType.number),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: CupertinoTextField(controller: _capacityController, placeholder: '용량 (g/ml)', keyboardType: TextInputType.number)),
            const SizedBox(width: 8),
            Expanded(child: CupertinoTextField(controller: _quantityController, placeholder: '수량 (개)', keyboardType: TextInputType.number)),
          ],
        ),
        const SizedBox(height: 8),
        CupertinoTextField(controller: _shelfLifeController, placeholder: '유통기한 (남은 일수)', keyboardType: TextInputType.number),
        const SizedBox(height: 12),
        const Text('카테고리 선택'),
        CupertinoSegmentedControl<String>(
          groupValue: _category,
          onValueChanged: (val) => setState(() => _category = val),
          children: const {
            'Fresh Food': Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('신선식품')),
            'Daily Necessities': Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('생필품')),
          },
        ),
      ],
    );
  }

  Widget _buildResultCard(CalculatorViewModel viewModel) {
    final result = viewModel.lastResult!;
    final isSmall = result.recommendationType.name == 'small';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSmall ? CupertinoColors.systemYellow.withOpacity(0.1) : CupertinoColors.systemGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSmall ? CupertinoColors.systemYellow : CupertinoColors.systemGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('AI 추천 결과', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(
                '단위가격: ₩${result.trueUnitPrice.toStringAsFixed(1)} / 100g',
                style: const TextStyle(color: CupertinoColors.secondaryLabel),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            isSmall ? '📦 소용량 구매 추천' : '🛒 대용량 구매 추천',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isSmall ? CupertinoColors.systemOrange : CupertinoColors.systemGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(result.recommendationReason),
        ],
      ),
    );
  }

  void _onAnalyze() {
    final viewModel = context.read<CalculatorViewModel>();
    
    final product = Product(
      name: _nameController.text,
      category: _category,
      price: int.tryParse(_priceController.text) ?? 0,
      shippingFee: int.tryParse(_shippingController.text) ?? 0,
      unitCapacity: double.tryParse(_capacityController.text) ?? 0,
      unitType: 'unit',
      quantity: int.tryParse(_quantityController.text) ?? 1,
      shelfLifeDays: int.tryParse(_shelfLifeController.text) ?? 7,
      productUrl: '',
    );

    viewModel.analyzeProduct(product);
  }
}
