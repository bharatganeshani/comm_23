class EnquiryReplyModel {
  const EnquiryReplyModel({
    required this.id,
    required this.enquiryId,
    required this.senderId,
    required this.senderRole,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String enquiryId;
  final String senderId;
  final String senderRole;
  final String message;
  final DateTime createdAt;

  factory EnquiryReplyModel.fromMap(Map<String, dynamic> map) {
    return EnquiryReplyModel(
      id: map['id'] as String,
      enquiryId: map['enquiry_id'] as String,
      senderId: map['sender_id'] as String? ?? map['vendor_id'] as String,
      senderRole: map['sender_role'] as String? ?? 'vendor',
      message: (map['message'] as String?) ?? '',
      createdAt: DateTime.tryParse(map['created_at'].toString()) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'enquiry_id': enquiryId,
      'sender_id': senderId,
      'sender_role': senderRole,
      'message': message,
    };
  }
}
