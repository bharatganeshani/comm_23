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
      productName: (map['name'] as String?) ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      category: (map['category'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      imageUrl: map['image_url'] as String?,
      isAvailable: (map['available'] as bool?) ?? true,
      isPopular: false,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shop_id': shopId,
      'name': productName,
      'price': price,
      'category': category,
      'description': description,
      'image_url': imageUrl,
      'available': isAvailable,
    };
  }
}
