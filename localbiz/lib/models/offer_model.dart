class OfferModel {
  const OfferModel({
    required this.id,
    required this.shopId,
    required this.title,
    required this.discount,
    required this.validUntil,
    this.description = '',
  });

  final String id;
  final String shopId;
  final String title;
  final String discount;
  final DateTime validUntil;
  final String description;

  factory OfferModel.fromMap(Map<String, dynamic> map) {
    return OfferModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      title: (map['title'] as String?) ?? '',
      discount: (map['discount'] as String?) ?? '',
      validUntil: DateTime.tryParse(map['valid_until'].toString()) ?? DateTime.now(),
      description: (map['description'] as String?) ?? '',
    );
  }
}
