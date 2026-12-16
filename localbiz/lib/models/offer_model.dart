class OfferModel {
  const OfferModel({
    required this.id,
    required this.shopId,
    required this.vendorId,
    required this.title,
    required this.discount,
    required this.validUntil,
    this.description = '',
    this.createdAt,
    this.shopName = '',
  });

  final String id;
  final String shopId;
  final String vendorId;
  final String title;
  final String discount;
  final DateTime validUntil;
  final String description;
  final DateTime? createdAt;
  final String shopName;

  factory OfferModel.fromMap(Map<String, dynamic> map) {
    final shopData = map['shops'];
    final shop = shopData is List && shopData.isNotEmpty
        ? shopData.first as Map<String, dynamic>
        : shopData is Map<String, dynamic>
        ? shopData
        : const <String, dynamic>{};
    return OfferModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      vendorId: map['vendor_id'] as String? ?? shop['owner_id'] as String? ?? '',
      title: (map['title'] as String?) ?? '',
      discount: (map['discount'] as String?) ?? '',
      validUntil: DateTime.tryParse(map['valid_until'].toString()) ?? DateTime.now(),
      description: (map['description'] as String?) ?? '',
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
      shopName: (shop['shop_name'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shop_id': shopId,
      'title': title,
      'description': description,
      'discount': discount,
      'valid_until': validUntil.toIso8601String(),
    };
  }

  bool get isActive => validUntil.isAfter(DateTime.now().subtract(const Duration(days: 1)));
}
