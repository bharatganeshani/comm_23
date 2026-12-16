import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> getProductsForShop(
    String shopId, {
    bool availableOnly = false,
  }) async {
    try {
      var query = supabase
          .from('products')
          .select(
            '*, shops!inner(shop_name, owner_id, address, contact_number)',
          )
          .eq('shop_id', shopId);
      if (availableOnly) query = query.eq('is_available', true);
      final response = await query.order('created_at', ascending: false);
      return (response as List)
          .map((row) => ProductModel.fromMap(row))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load products: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<ProductModel> createProduct({
    required String shopId,
    required String productName,
    required double price,
    String category = '',
    String description = '',
    String? imageUrl,
    bool isAvailable = true,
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
    String category = '',
    String description = '',
    String? imageUrl,
    bool? isAvailable,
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

  Future<ProductModel?> getProductById(String productId) async {
    try {
      final response = await supabase
          .from('products')
          .select(
            '*, shops!inner(shop_name, owner_id, address, contact_number)',
          )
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
          .select(
            '*, shops!inner(shop_name, owner_id, address, contact_number)',
          )
          .eq('is_available', true)
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List).map((e) => ProductModel.fromMap(e)).toList();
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
          .select(
            '*, shops!inner(shop_name, owner_id, address, contact_number)',
          )
          .eq('is_available', true)
          .ilike('product_name', '%$query%')
          .order('created_at', ascending: false);

      return (response as List).map((e) => ProductModel.fromMap(e)).toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to search products: ${e.message}');
    } catch (e) {
      throw Exception('Failed to search products: $e');
    }
  }
}
