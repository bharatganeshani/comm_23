import '../services/supabase_client.dart';

class InteractionService {
  Future<void> logInteraction({
    required String eventType,
    required String shopId,
    required String vendorId,
    String? productId,
  }) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      await supabase.from('interactions').insert({
        'shop_id': shopId,
        'vendor_id': vendorId,
        'customer_id': user.id,
        'product_id': productId,
        'event_type': eventType,
      });
    } catch (_) {
      // Silently fail - analytics should never block the user
    }
  }
}
