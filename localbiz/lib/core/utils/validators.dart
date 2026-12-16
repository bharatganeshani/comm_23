import '../../core/constants/app_constants.dart';

class AppValidators {
  static String? requiredField(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8 || digits.length > 15) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? confirmPassword(String? value, String originalPassword) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != originalPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return 'Enter a valid positive price';
    }
    return null;
  }

  static String? enquiryMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Message is required';
    }
    final trimmed = value.trim();
    if (trimmed.length < Limits.enquiryMinChars) {
      return 'Enter at least ${Limits.enquiryMinChars} characters so the shop knows what you need.';
    }
    if (trimmed.length > Limits.enquiryMaxChars) {
      return 'Keep it under ${Limits.enquiryMaxChars} characters.';
    }
    return null;
  }

  static String? replyMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Reply is required';
    }
    final trimmed = value.trim();
    if (trimmed.length < Limits.replyMinChars) {
      return 'Reply must be at least ${Limits.replyMinChars} character.';
    }
    if (trimmed.length > Limits.replyMaxChars) {
      return 'Keep it under ${Limits.replyMaxChars} characters.';
    }
    return null;
  }
}
