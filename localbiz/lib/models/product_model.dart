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
    this.isPopular = false,
    this.createdAt,
  });

  final String id;
  final String shopId;
  final String productName;
  final double price;
  final String category;
  final String description;
  final String? imageUrl;
  final bool isAvailable;
  final bool isPopular;
  final DateTime? createdAt;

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
      isPopular: (map['is_popular'] as bool?) ?? false,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shop_id': shopId,
      'product_name': productName,
      'price': price,
      'category': category,
      'description': description,
      'image_url': imageUrl,
      'is_available': isAvailable,
      'is_popular': isPopular,
    };
  }
}