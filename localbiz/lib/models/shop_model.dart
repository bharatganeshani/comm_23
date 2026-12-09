class ShopModel {
  const ShopModel({
    required this.id,
    required this.ownerId,
    required this.shopName,
    required this.category,
    this.description = '',
    this.address = '',
    this.contactNumber = '',
    this.imageUrl,
    this.isActive = true,
  });

  final String id;
  final String ownerId;
  final String shopName;
  final String category;
  final String description;
  final String address;
  final String contactNumber;
  final String? imageUrl;
  final bool isActive;

  factory ShopModel.fromMap(Map<String, dynamic> map) {
    return ShopModel(
      id: map['id'] as String,
      ownerId: map['owner_id'] as String,
      shopName: (map['shop_name'] as String?) ?? '',
      category: (map['category'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      address: (map['address'] as String?) ?? '',
      contactNumber: (map['contact_number'] as String?) ?? '',
      imageUrl: map['image_url'] as String?,
      isActive: (map['is_active'] as bool?) ?? true,
    );
  }
}
