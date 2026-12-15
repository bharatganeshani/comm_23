class EnquiryReplyModel {
  const EnquiryReplyModel({
    required this.id,
    required this.enquiryId,
    required this.vendorId,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String enquiryId;
  final String vendorId;
  final String message;
  final DateTime createdAt;

  factory EnquiryReplyModel.fromMap(Map<String, dynamic> map) {
    return EnquiryReplyModel(
      id: map['id'] as String,
      enquiryId: map['enquiry_id'] as String,
      vendorId: map['vendor_id'] as String,
      message: (map['message'] as String?) ?? '',
      createdAt: DateTime.tryParse(map['created_at'].toString()) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'enquiry_id': enquiryId,
      'vendor_id': vendorId,
      'message': message,
    };
  }
}