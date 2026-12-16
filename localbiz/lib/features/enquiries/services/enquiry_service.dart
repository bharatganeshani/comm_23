import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../models/enquiry_model.dart';
import '../../../models/enquiry_reply_model.dart';

class EnquiryService {
  Future<EnquiryModel> sendEnquiry({
    required String shopId,
    required String vendorId,
    required String customerId,
    required String message,
    String? productId,
  }) async {
    final validationError = AppValidators.enquiryMessage(message);
    if (validationError != null) {
      throw Exception(validationError);
    }
    final trimmed = message.trim();

    try {
      final response = await supabase
          .from('enquiries')
          .insert({
            'shop_id': shopId,
            'vendor_id': vendorId,
            'customer_id': customerId,
            'product_id': productId,
            'message': trimmed,
            'status': EnquiryStatus.open,
          })
          .select()
          .single();

      return EnquiryModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to send enquiry: ${e.message}');
    } catch (e) {
      throw Exception('Failed to send enquiry: $e');
    }
  }

  Stream<List<EnquiryModel>> enquiriesForVendor(String vendorId) {
    return _watchEnquiries('vendor_id', vendorId);
  }

  Stream<List<EnquiryModel>> enquiriesForCustomer(String customerId) {
    return _watchEnquiries('customer_id', customerId);
  }

  Stream<List<EnquiryModel>> _watchEnquiries(String column, String userId) {
    return supabase
        .from('enquiries')
        .stream(primaryKey: ['id'])
        .eq(column, userId)
        .order('last_activity_at', ascending: false)
        .asyncMap((_) async {
          final response = await supabase
              .from('enquiries')
              .select('*, shops!inner(shop_name), products(product_name)')
              .eq(column, userId)
              .order('last_activity_at', ascending: false);
          return (response as List)
              .map((row) => EnquiryModel.fromMapWithJoins(row))
              .toList();
        });
  }

  Stream<List<EnquiryReplyModel>> repliesFor(String enquiryId) {
    return supabase
        .from('enquiry_replies')
        .stream(primaryKey: ['id'])
        .eq('enquiry_id', enquiryId)
        .order('created_at', ascending: true)
        .map((data) => data.map((e) => EnquiryReplyModel.fromMap(e)).toList());
  }

  Future<void> sendMessage(
    String enquiryId,
    String message, {
    required bool isVendor,
  }) async {
    final validationError = AppValidators.replyMessage(message);
    if (validationError != null) {
      throw Exception(validationError);
    }
    final trimmed = message.trim();

    final user = supabase.auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    try {
      final enquiry = await supabase
          .from('enquiries')
          .select('vendor_id')
          .eq('id', enquiryId)
          .single();
      final vendorId = enquiry['vendor_id'] as String;

      await supabase.from('enquiry_replies').insert({
        'enquiry_id': enquiryId,
        'vendor_id': vendorId,
        'sender_id': user.id,
        'sender_role': isVendor ? 'vendor' : 'customer',
        'message': trimmed,
      });
    } on PostgrestException catch (e) {
      throw Exception('Failed to send reply: ${e.message}');
    } catch (e) {
      throw Exception('Failed to send reply: $e');
    }
  }

  Future<void> replyToEnquiry(String enquiryId, String message) =>
      sendMessage(enquiryId, message, isVendor: true);

  Future<void> markReplied(String enquiryId) async {
    await _updateEnquiryStatus(enquiryId, EnquiryStatus.replied);
  }

  Future<void> _updateEnquiryStatus(String enquiryId, String status) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    final updated = await supabase
        .from('enquiries')
        .update({'status': status})
        .eq('id', enquiryId)
        .eq('vendor_id', user.id)
        .select('id')
        .maybeSingle();

    if (updated == null) {
      throw Exception('The enquiry was not found or you cannot update it.');
    }
  }
}
