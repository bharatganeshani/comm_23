import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../models/offer_model.dart';

class OfferService {
  Future<List<OfferModel>> offersForShop(
    String shopId, {
    bool activeOnly = false,
  }) async {
    try {
      var query = supabase
          .from('offers')
          .select('*, shops!inner(owner_id, shop_name)')
          .eq('shop_id', shopId);
      if (activeOnly) {
        query = query.gte('valid_until', DateTime.now().toUtc().toIso8601String());
      }
      final response = await query.order('created_at', ascending: false);
      return (response as List).map((row) => OfferModel.fromMap(row)).toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load offers: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load offers: $e');
    }
  }

  Future<OfferModel> addOffer({
    required String shopId,
    required String title,
    required String discount,
    required DateTime validUntil,
    String description = '',
  }) async {
    try {
      final response = await supabase
          .from('offers')
          .insert({
            'shop_id': shopId,
            'title': title,
            'discount': discount,
            'valid_until': validUntil.toIso8601String(),
            'description': description,
          })
          .select()
          .single();

      return OfferModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to add offer: ${e.message}');
    } catch (e) {
      throw Exception('Failed to add offer: $e');
    }
  }

  Future<OfferModel> updateOffer({
    required String offerId,
    required String shopId,
    required String title,
    required String discount,
    required DateTime validUntil,
    String description = '',
  }) async {
    try {
      final response = await supabase
          .from('offers')
          .update({
            'title': title,
            'discount': discount,
            'valid_until': validUntil.toIso8601String(),
            'description': description,
          })
          .eq('id', offerId)
          .eq('shop_id', shopId)
          .select()
          .single();

      return OfferModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update offer: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update offer: $e');
    }
  }

  Future<void> deleteOffer({
    required String offerId,
    required String shopId,
  }) async {
    try {
      await supabase
          .from('offers')
          .delete()
          .eq('id', offerId)
          .eq('shop_id', shopId);
    } on PostgrestException catch (e) {
      throw Exception('Failed to delete offer: ${e.message}');
    } catch (e) {
      throw Exception('Failed to delete offer: $e');
    }
  }

  Future<List<OfferModel>> getActiveOffers({int limit = 10}) async {
    try {
      final now = DateTime.now().toUtc().toIso8601String();
      final response = await supabase
          .from('offers')
          .select('*, shops!inner(owner_id, shop_name)')
          .gte('valid_until', now)
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List).map((e) => OfferModel.fromMap(e)).toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load offers: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load offers: $e');
    }
  }
}
