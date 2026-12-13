enum UserRole {
  customer('customer'),
  vendor('vendor');

  const UserRole(this.value);
  final String value;

  static UserRole fromString(String? raw) {
    return raw == 'vendor' ? UserRole.vendor : UserRole.customer;
  }

  String get label => this == UserRole.vendor ? 'Vendor' : 'Customer';
}

class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.createdAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;
  final UserRole role;
  final DateTime? createdAt;

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'] as String,
      fullName: (map['full_name'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      phone: (map['phone'] as String?) ?? '',
      role: UserRole.fromString(map['role'] as String?),
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'role': role.value,
    };
  }
}
