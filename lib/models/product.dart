class Product {
  final String name;
  final String category;
  final int price;
  final int shippingFee;
  final double unitCapacity; // e.g., 500
  final String unitType;      // e.g., 'g', 'ml'
  final int quantity;        // e.g., 2
  final int shelfLifeDays;
  final String productUrl;

  Product({
    required this.name,
    required this.category,
    required this.price,
    required this.shippingFee,
    required this.unitCapacity,
    required this.unitType,
    required this.quantity,
    required this.shelfLifeDays,
    required this.productUrl,
  });

  double get totalCapacity => unitCapacity * quantity;
}
