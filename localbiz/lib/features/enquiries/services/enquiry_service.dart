import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/supabase_client.dart';
import '../../../models/enquiry_model.dart';

class EnquiryService {
  Future<EnquiryModel> sendEnquiry({
    required String shopId,
    required String vendorId,
    required String customerId,
    required String message,
    String? productId,
  }) async {
    try {
      final response = await supabase
          .from('enquiries')
          .insert({
            'shop_id': shopId,
            'vendor_id': vendorId,
            'customer_id': customerId,
            'product_id': productId,
            'message': message,
            'status': 'open',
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
    return supabase
        .from('enquiries')
        .stream(primaryKey: ['id'])
        .eq('vendor_id', vendorId)
        .order('created_at', ascending: false)
        .map((data) => data
            .map((e) => EnquiryModel.fromMap(e))
            .toList());
  }

  Stream<List<EnquiryModel>> enquiriesForCustomer(String customerId) {
    return supabase
        .from('enquiries')
        .stream(primaryKey: ['id'])
        .eq('customer_id', customerId)
        .order('created_at', ascending: false)
        .map((data) => data
            .map((e) => EnquiryModel.fromMap(e))
            .toList());
  }

  Future<void> markReplied(String enquiryId) async {
    try {
      await supabase
          .from('enquiries')
          .update({'status': 'replied'})
          .eq('id', enquiryId);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update enquiry: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update enquiry: $e');
    }
  }
}