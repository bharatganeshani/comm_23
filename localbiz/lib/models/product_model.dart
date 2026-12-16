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
    this.createdAt,
    this.shopName = '',
    this.vendorId = '',
    this.shopAddress = '',
    this.shopContactNumber = '',
  });

  final String id;
  final String shopId;
  final String productName;
  final double price;
  final String category;
  final String description;
  final String? imageUrl;
  final bool isAvailable;
  final DateTime? createdAt;
  final String shopName;
  final String vendorId;
  final String shopAddress;
  final String shopContactNumber;

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    final shopData = map['shops'];
    final shop = shopData is List && shopData.isNotEmpty
        ? shopData.first as Map<String, dynamic>
        : shopData is Map<String, dynamic>
        ? shopData
        : const <String, dynamic>{};
    return ProductModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      productName:
          (map['product_name'] as String?) ?? (map['name'] as String?) ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      category: (map['category'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      imageUrl: map['image_url'] as String?,
      isAvailable: (map['is_available'] as bool?) ?? true,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
      shopName: (shop['shop_name'] as String?) ?? '',
      vendorId: (shop['owner_id'] as String?) ?? '',
      shopAddress: (shop['address'] as String?) ?? '',
      shopContactNumber: (shop['contact_number'] as String?) ?? '',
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
    };
  }
}
