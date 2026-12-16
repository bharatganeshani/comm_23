import '../core/constants/app_constants.dart';

class EnquiryModel {
  const EnquiryModel({
    required this.id,
    required this.shopId,
    required this.customerId,
    required this.vendorId,
    required this.message,
    required this.status,
    required this.createdAt,
    this.productId,
    this.productName,
    this.shopName,
    this.lastMessage,
    this.lastMessageAt,
    this.lastSenderRole,
  });

  final String id;
  final String shopId;
  final String? productId;
  final String customerId;
  final String vendorId;
  final String message;
  final String status;
  final DateTime createdAt;
  final String? productName;
  final String? shopName;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final String? lastSenderRole;

  factory EnquiryModel.fromMap(Map<String, dynamic> map) {
    final createdAt =
        DateTime.tryParse(map['created_at'].toString()) ?? DateTime.now();
    final message = (map['message'] as String?) ?? '';
    return EnquiryModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      productId: map['product_id'] as String?,
      customerId: map['customer_id'] as String,
      vendorId: map['vendor_id'] as String,
      message: message,
      status: (map['status'] as String?) ?? EnquiryStatus.open,
      createdAt: createdAt,
      productName: null,
      shopName: map['shop_name'] as String?,
      lastMessage: map['last_message'] as String? ?? message,
      lastMessageAt:
          DateTime.tryParse(map['last_activity_at']?.toString() ?? '') ??
          createdAt,
      lastSenderRole: map['last_sender_role'] as String? ?? 'customer',
    );
  }

  factory EnquiryModel.fromMapWithJoins(Map<String, dynamic> map) {
    String? shopName;
    String? productName;
    final createdAt =
        DateTime.tryParse(map['created_at'].toString()) ?? DateTime.now();
    final message = (map['message'] as String?) ?? '';

    // Handle joined shop data
    if (map['shops'] != null) {
      final shopData = map['shops'];
      if (shopData is Map) {
        shopName = shopData['shop_name'] as String?;
      } else if (shopData is List && shopData.isNotEmpty) {
        shopName = shopData.first['shop_name'] as String?;
      }
    }

    // Handle joined product data
    if (map['products'] != null) {
      final productData = map['products'];
      if (productData is Map) {
        productName = productData['product_name'] as String?;
      } else if (productData is List && productData.isNotEmpty) {
        productName = productData.first['product_name'] as String?;
      }
    }

    return EnquiryModel(
      id: map['id'] as String,
      shopId: map['shop_id'] as String,
      productId: map['product_id'] as String?,
      customerId: map['customer_id'] as String,
      vendorId: map['vendor_id'] as String,
      message: message,
      status: (map['status'] as String?) ?? EnquiryStatus.open,
      createdAt: createdAt,
      productName: productName,
      shopName: shopName,
      lastMessage: map['last_message'] as String? ?? message,
      lastMessageAt:
          DateTime.tryParse(map['last_activity_at']?.toString() ?? '') ??
          createdAt,
      lastSenderRole: map['last_sender_role'] as String? ?? 'customer',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shop_id': shopId,
      'product_id': productId,
      'customer_id': customerId,
      'vendor_id': vendorId,
      'message': message,
      'status': status,
    };
  }
}
