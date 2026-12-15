import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_client.dart';
import '../../../core/services/address_geocoder.dart';
import '../../../models/shop_model.dart';

class ShopService {
  Future<ShopModel?> getMyShop(String userId) async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('owner_id', userId)
          .maybeSingle();

      if (response == null) return null;
      return ShopModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load shop: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load shop: $e');
    }
  }

  Future<LatLng?> _geocodeAddress(String address) async {
    if (kIsWeb) {
      final coordinates = await geocodeAddressInBrowser(address);
      if (coordinates != null) {
        return LatLng(coordinates.latitude, coordinates.longitude);
      }
    }

    try {
      final geocoding = Geocoding();
      final locations = await geocoding.locationFromAddress(address);
      if (locations.isNotEmpty) {
        final place = locations.first;
        return LatLng(place.latitude, place.longitude);
      }
    } catch (_) {}
    return null;
  }

  Future<ShopModel> createShop({
    required String ownerId,
    required String shopName,
    required String category,
    String description = '',
    String address = '',
    String contactNumber = '',
    String? imageUrl,
    List<String> imageUrls = const [],
    double? latitude,
    double? longitude,
  }) async {
    // Prefer coordinates supplied by the device/browser location picker.
    LatLng? coordinates = latitude != null && longitude != null
        ? LatLng(latitude, longitude)
        : null;
    if (coordinates == null && address.isNotEmpty) {
      coordinates = await _geocodeAddress(address);
    }
    if (coordinates == null) {
      throw Exception(
        'Could not find an exact shop location. Enter a complete street address or use “Use my location” before saving.',
      );
    }

    try {
      final response = await supabase
          .from('shops')
          .insert({
            'owner_id': ownerId,
            'shop_name': shopName,
            'category': category,
            'description': description,
            'address': address,
            'latitude': coordinates?.latitude,
            'longitude': coordinates?.longitude,
            'contact_number': contactNumber,
            'image_url': imageUrl,
            'image_urls': imageUrls,
            'is_active': true,
          })
          .select()
          .single();

      return ShopModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to create shop: ${e.message}');
    } catch (e) {
      throw Exception('Failed to create shop: $e');
    }
  }

  Future<ShopModel> updateShop({
    required String shopId,
    required String ownerId,
    required String shopName,
    required String category,
    String description = '',
    String address = '',
    String contactNumber = '',
    String? imageUrl,
    List<String> imageUrls = const [],
    double? latitude,
    double? longitude,
    bool? isActive,
  }) async {
    // Prefer coordinates supplied by the device/browser location picker.
    LatLng? coordinates = latitude != null && longitude != null
        ? LatLng(latitude, longitude)
        : null;
    if (coordinates == null && address.isNotEmpty) {
      coordinates = await _geocodeAddress(address);
    }
    if (coordinates == null) {
      throw Exception(
        'Could not find an exact shop location. Enter a complete street address or use “Use my location” before saving.',
      );
    }

    try {
      final response = await supabase
          .from('shops')
          .update({
            'shop_name': shopName,
            'category': category,
            'description': description,
            'address': address,
            'latitude': coordinates?.latitude,
            'longitude': coordinates?.longitude,
            'contact_number': contactNumber,
            'image_url': imageUrl,
            'image_urls': imageUrls,
            if (isActive != null) 'is_active': isActive,
          })
          .eq('id', shopId)
          .eq('owner_id', ownerId)
          .select()
          .single();

      return ShopModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update shop: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update shop: $e');
    }
  }

  Future<ShopModel?> getShopById(String shopId) async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('id', shopId)
          .maybeSingle();

      if (response == null) return null;
      return ShopModel.fromMap(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to load shop: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load shop: $e');
    }
  }

  Future<List<ShopModel>> getAllShops({
    bool onlyActive = true,
    int limit = 20,
  }) async {
    try {
      var query = supabase.from('shops').select();
      if (onlyActive) {
        query = query.eq('is_active', true);
      }
      final response = await query
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List)
          .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load shops: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load shops: $e');
    }
  }

  Future<List<ShopModel>> getShopsByCategory(String category) async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('category', category)
          .eq('is_active', true)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load shops: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load shops: $e');
    }
  }

  Future<List<ShopModel>> searchShops(String query) async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('is_active', true)
          .ilike('shop_name', '%$query%')
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to search shops: ${e.message}');
    } catch (e) {
      throw Exception('Failed to search shops: $e');
    }
  }

  Future<List<ShopModel>> getNearbyShops({
    required double userLat,
    required double userLng,
    double maxDistanceKm = 10,
  }) async {
    try {
      final allShops = await getAllShops();
      final nearby = <ShopModel>[];

      for (final shop in allShops) {
        if (shop.latitude != null && shop.longitude != null) {
          final distance = Geolocator.distanceBetween(
            userLat,
            userLng,
            shop.latitude!,
            shop.longitude!,
          );
          if (distance <= maxDistanceKm * 1000) {
            nearby.add(shop);
          }
        }
      }

      nearby.sort((a, b) {
        final distA = Geolocator.distanceBetween(
          userLat,
          userLng,
          a.latitude!,
          a.longitude!,
        );
        final distB = Geolocator.distanceBetween(
          userLat,
          userLng,
          b.latitude!,
          b.longitude!,
        );
        return distA.compareTo(distB);
      });

      return nearby;
    } catch (e) {
      throw Exception('Failed to get nearby shops: $e');
    }
  }

  Future<List<ShopModel>> getShopsInBounds({
    required double south,
    required double north,
    required double west,
    required double east,
  }) async {
    try {
      final response = await supabase
          .from('shops')
          .select()
          .eq('is_active', true)
          .gte('latitude', south)
          .lte('latitude', north)
          .gte('longitude', west)
          .lte('longitude', east)
          .limit(100);

      return (response as List)
          .map((e) => ShopModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load shops in bounds: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load shops in bounds: $e');
    }
  }
}
