import '../services/supabase_client.dart';
import '../constants/app_constants.dart';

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
        'customer_id': user.id,
        'product_id': productId,
        'event_type': eventType,
      });
    } catch (_) {
      // Silently fail - analytics should never block the user
    }
  }

  Future<void> logShopView({
    required String shopId,
    required String vendorId,
  }) async {
    await logInteraction(
      eventType: EventType.shopView,
      shopId: shopId,
      vendorId: vendorId,
    );
  }

  Future<void> logProductView({
    required String shopId,
    required String vendorId,
    required String productId,
  }) async {
    await logInteraction(
      eventType: EventType.productView,
      shopId: shopId,
      vendorId: vendorId,
      productId: productId,
    );
  }

  Future<void> logOfferView({
    required String shopId,
    required String vendorId,
  }) async {
    await logInteraction(
      eventType: EventType.offerView,
      shopId: shopId,
      vendorId: vendorId,
    );
  }

  Future<void> logOfferClick({
    required String shopId,
    required String vendorId,
  }) async {
    await logInteraction(
      eventType: EventType.offerClick,
      shopId: shopId,
      vendorId: vendorId,
    );
  }

  Future<void> logEnquiry({
    required String shopId,
    required String vendorId,
    String? productId,
  }) async {
    await logInteraction(
      eventType: EventType.enquiry,
      shopId: shopId,
      vendorId: vendorId,
      productId: productId,
    );
  }
}
