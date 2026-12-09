import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/supabase_client.dart';
import '../../../models/product_model.dart';

class ProductService {
  Stream<List<ProductModel>> productsForShop(String shopId) {
    return supabase
        .from('products')
        .stream(primaryKey: ['id'])
        .eq('shop_id', shopId)
        .order('created_at', ascending: false)
        .map((data) => data
            .map((e) => ProductModel.fromMap(e))
            .toList());
  }

  Future<ProductModel> addProduct({
    required String shopId,
    required String productName,
    required double price,
    required String category,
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
      throw Exception('Failed to add product: ${e.message}');
    } catch (e) {
      throw Exception('Failed to add product: $e');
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