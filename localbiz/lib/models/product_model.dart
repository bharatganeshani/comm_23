class ProductModel {
  const ProductModel({
    required this.id,
    required this.shopId,
    required this.productName,
    required this.price,
    required this.category,
    this.description = '',
    this.imageUrl,
    this.isAvailable = true,
  });

  final String id;
  final String shopId;
  final String productName;
  final double price;
  final String category;
  final String description;
  final String? imageUrl;
  final bool isAvailable;

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      productName: (map['product_name'] as String?) ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      category: (map['category'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      imageUrl: map['image_url'] as String?,
      isAvailable: (map['is_available'] as bool?) ?? true,
    );
  }
}
