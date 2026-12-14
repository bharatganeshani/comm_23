import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/supabase_client.dart';

class StorageService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickImage() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      return picked;
    } on Exception catch (e) {
      if (kDebugMode) debugPrint('StorageService.pickImage error: $e');
      return null;
    }
  }

  Future<String> uploadShopImage(XFile picked) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('Not signed in');
      }

      final userId = user.id;
      final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage.from('shop-images').upload(
        path,
        File(picked.path),
        fileOptions: const FileOptions(contentType: 'image/jpeg', upsert: false),
      );

      return supabase.storage.from('shop-images').getPublicUrl(path);
    } on Exception catch (e) {
      final errorStr = e.toString().toLowerCase();
      String message;

      if (errorStr.contains('not signed in') || errorStr.contains('unauthorized') || errorStr.contains('401')) {
        message = 'Please sign in again.';
      } else if (errorStr.contains('row-level security') || errorStr.contains('permission denied') || errorStr.contains('403')) {
        message = 'Image upload was blocked. Check the shop-images storage policy.';
      } else if (errorStr.contains('bucket not found') || errorStr.contains('404')) {
        message = 'The shop-images bucket was not found in Supabase.';
      } else if (errorStr.contains('socket') || errorStr.contains('network') || errorStr.contains('connection') || errorStr.contains('timeout')) {
        message = 'Check your internet connection and try again.';
      } else {
        message = 'Image upload failed. Please try again.';
      }

      if (kDebugMode) debugPrint('StorageService.uploadShopImage error: $e');
      throw Exception(message);
    }
  }

  Future<String> uploadProductImage(XFile picked) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('Not signed in');
      }

      final userId = user.id;
      final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage.from('product-images').upload(
        path,
        File(picked.path),
        fileOptions: const FileOptions(contentType: 'image/jpeg', upsert: false),
      );

      return supabase.storage.from('product-images').getPublicUrl(path);
    } on Exception catch (e) {
      final errorStr = e.toString().toLowerCase();
      String message;

      if (errorStr.contains('not signed in') || errorStr.contains('unauthorized') || errorStr.contains('401')) {
        message = 'Please sign in again.';
      } else if (errorStr.contains('row-level security') || errorStr.contains('permission denied') || errorStr.contains('403')) {
        message = 'Image upload was blocked. Check the product-images storage policy.';
      } else if (errorStr.contains('bucket not found') || errorStr.contains('404')) {
        message = 'The product-images bucket was not found in Supabase.';
      } else if (errorStr.contains('socket') || errorStr.contains('network') || errorStr.contains('connection') || errorStr.contains('timeout')) {
        message = 'Check your internet connection and try again.';
      } else {
        message = 'Image upload failed. Please try again.';
      }

      if (kDebugMode) debugPrint('StorageService.uploadProductImage error: $e');
      throw Exception(message);
    }
  }
}