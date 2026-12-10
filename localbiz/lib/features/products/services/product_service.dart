import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/supabase_client.dart';
import '../../../models/product_model.dart';

class ProductService {
  Stream<List<ProductModel>> getProductsForShop(String shopId) {
    return supabase
        .from('products')
        .stream(primaryKey: ['id'])
        .eq('shop_id', shopId)
        .order('created_at', ascending: false)
        .map((data) => data
            .map((e) => ProductModel.fromMap(e))
            .toList());
  }

  Future<ProductModel> createProduct({
    required String shopId,
    required String productName,
    required double price,
    required String category,
    String description = '',
    String? imageUrl,
    bool isAvailable = true,
    bool isPopular = false,
  }) async {
    try {
      final response = await supabase
          .from('products')
          .insert({
            'shop_id': shopId,
            'product_name': productName,
            'price': price,
            'category': category,
            'description': description,
            'image_url': imageUrl,
            'is_available': isAvailable,
            'is_popular': isPopular,
          })
          .select()
          .single();

      return ProductModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to create product: ${e.message}');
    } catch (e) {
      throw Exception('Failed to create product: $e');
    }
  }

  Future<ProductModel> updateProduct({
    required String productId,
    required String shopId,
    required String productName,
    required double price,
    required String category,
    String description = '',
    String? imageUrl,
    bool? isAvailable,
    bool? isPopular,
  }) async {
    try {
      final response = await supabase
          .from('products')
          .update({
            'product_name': productName,
            'price': price,
            'category': category,
            'description': description,
            'image_url': imageUrl,
            if (isAvailable != null) 'is_available': isAvailable,
            if (isPopular != null) 'is_popular': isPopular,
          })
          .eq('id', productId)
          .eq('shop_id', shopId)
          .select()
          .single();

      return ProductModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update product: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  Future<void> deleteProduct({
    required String productId,
    required String shopId,
  }) async {
    try {
      await supabase
          .from('products')
          .delete()
          .eq('id', productId)
          .eq('shop_id', shopId);
    } on PostgrestException catch (e) {
      throw Exception('Failed to delete product: ${e.message}');
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  Future<void> setAvailability({
    required String productId,
    required String shopId,
    required bool isAvailable,
  }) async {
    try {
      await supabase
          .from('products')
          .update({'is_available': isAvailable})
          .eq('id', productId)
          .eq('shop_id', shopId);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update availability: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update availability: $e');
    }
  }

  Future<void> setPopular({
    required String productId,
    required String shopId,
    required bool isPopular,
  }) async {
    try {
      await supabase
          .from('products')
          .update({'is_popular': isPopular})
          .eq('id', productId)
          .eq('shop_id', shopId);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update popular status: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update popular status: $e');
    }
  }

  Future<ProductModel?> getProductById(String productId) async {
    try {
      final response = await supabase
          .from('products')
          .select()
          .eq('id', productId)
          .maybeSingle();

      if (response == null) return null;
      return ProductModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load product: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load product: $e');
    }
  }

  Future<List<ProductModel>> getLatestProducts({int limit = 10}) async {
    try {
      final response = await supabase
          .from('products')
          .select()
          .eq('is_available', true)
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List)
          .map((e) => ProductModel.fromMap(e))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load products: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await supabase
          .from('products')
          .select()
          .eq('is_available', true)
          .ilike('product_name', '%$query%')
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => ProductModel.fromMap(e))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to search products: ${e.message}');
    } catch (e) {
      throw Exception('Failed to search products: $e');
    }
  }
}