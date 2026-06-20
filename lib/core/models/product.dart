class MerchantProduct {
  const MerchantProduct({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.isAvailable,
    required this.isFeatured,
    required this.unit,
  });

  final String id;
  final String merchantId;
  final String name;
  final String description;
  final double price;
  final String category;
  final bool isAvailable;
  final bool isFeatured;
  final String unit;
}
