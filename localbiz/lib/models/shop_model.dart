class ShopModel {
  const ShopModel({
    required this.id,
    required this.ownerId,
    required this.shopName,
    required this.category,
    this.description = '',
    this.address = '',
    this.latitude,
    this.longitude,
    this.contactNumber = '',
    this.imageUrl,
    this.imageUrls = const [],
    this.isActive = true,
    this.createdAt,
  });

  final String id;
  final String ownerId;
  final String shopName;
  final String category;
  final String description;
  final String address;
  final double? latitude;
  final double? longitude;
  final String contactNumber;
  final String? imageUrl;
  final List<String> imageUrls;
  final bool isActive;
  final DateTime? createdAt;

  factory ShopModel.fromMap(Map<String, dynamic> map) {
    return ShopModel(
      id: map['id'] as String,
      ownerId: map['owner_id'] as String,
      shopName: (map['shop_name'] as String?) ?? '',
      category: (map['category'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      address: (map['address'] as String?) ?? '',
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      contactNumber: (map['contact_number'] as String?) ?? '',
      imageUrl:
          map['image_url'] as String? ??
          ((map['image_urls'] as List?)?.whereType<String>().firstOrNull),
      imageUrls: map['image_urls'] is List
          ? (map['image_urls'] as List).whereType<String>().toList()
          : (map['image_url'] is String
                ? [map['image_url'] as String]
                : const []),
      isActive: (map['is_active'] as bool?) ?? true,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'owner_id': ownerId,
      'shop_name': shopName,
      'category': category,
      'description': description,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'contact_number': contactNumber,
      'image_url': imageUrl,
      'image_urls': imageUrls,
      'is_active': isActive,
    };
  }
}
