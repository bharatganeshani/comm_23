import '../../core/constants/app_constants.dart';
import '../../l10n/app_localizations.dart';

class AppValidators {
  static String? requiredField(String? value, String label, {AppLocalizations? l10n}) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationRequired(label) ?? '$label is required';
    }
    return null;
  }

  static String? email(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationEmailRequired ?? 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return l10n?.validationEmailInvalid ?? 'Enter a valid email address';
    }
    return null;
  }

  static String? phone(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationPhoneRequired ?? 'Phone number is required';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8 || digits.length > 15) {
      return l10n?.validationPhoneInvalid ?? 'Enter a valid phone number';
    }
    return null;
  }

  static String? password(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.isEmpty) {
      return l10n?.validationPasswordRequired ?? 'Password is required';
    }
    if (value.length < 6) {
      return l10n?.validationPasswordMin('6') ?? 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? confirmPassword(String? value, String originalPassword, [AppLocalizations? l10n]) {
    if (value == null || value.isEmpty) {
      return l10n?.validationConfirmPassword ?? 'Please confirm your password';
    }
    if (value != originalPassword) {
      return l10n?.validationPasswordMismatch ?? 'Passwords do not match';
    }
    return null;
  }

  static String? price(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationPriceRequired ?? 'Price is required';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return l10n?.validationPriceInvalid ?? 'Enter a valid positive price';
    }
    return null;
  }

  static String? enquiryMessage(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationMessageRequired ?? 'Message is required';
    }
    final trimmed = value.trim();
    if (trimmed.length < Limits.enquiryMinChars) {
      return l10n?.validationEnquiryMin(Limits.enquiryMinChars.toString()) ??
          'Enter at least ${Limits.enquiryMinChars} characters so the shop knows what you need.';
    }
    if (trimmed.length > Limits.enquiryMaxChars) {
      return l10n?.validationMaxChars(Limits.enquiryMaxChars.toString()) ??
          'Keep it under ${Limits.enquiryMaxChars} characters.';
    }
    return null;
  }

  static String? replyMessage(String? value, [AppLocalizations? l10n]) {
    if (value == null || value.trim().isEmpty) {
      return l10n?.validationReplyRequired ?? 'Reply is required';
    }
    final trimmed = value.trim();
    if (trimmed.length < Limits.replyMinChars) {
      return l10n?.validationReplyMin(Limits.replyMinChars.toString()) ??
          'Reply must be at least ${Limits.replyMinChars} character.';
    }
    if (trimmed.length > Limits.replyMaxChars) {
      return l10n?.validationMaxChars(Limits.replyMaxChars.toString()) ??
          'Keep it under ${Limits.replyMaxChars} characters.';
    }
    return null;
  }
}
