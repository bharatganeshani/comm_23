import 'dart:async';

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

  Future<String> uploadImage(XFile picked, String bucket) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('Not signed in');
      }

      final userId = user.id;
      final mimeType = picked.mimeType ?? 'image/jpeg';
      final extension = mimeType.split('/').last.split('+').first;
      final path =
          '$userId/${DateTime.now().millisecondsSinceEpoch}.$extension';

      final imageBytes = await picked.readAsBytes();
      const maxImageBytes = 10 * 1024 * 1024;
      if (imageBytes.length > maxImageBytes) {
        throw Exception('Image is larger than the 10 MB upload limit.');
      }

      await supabase.storage
          .from(bucket)
          .uploadBinary(
            path,
            imageBytes,
            fileOptions: FileOptions(contentType: mimeType, upsert: false),
          )
          .timeout(const Duration(seconds: 45));

      return supabase.storage.from(bucket).getPublicUrl(path);
    } on TimeoutException {
      throw Exception('Image upload timed out. Check your connection and try again.');
    } on Exception catch (e) {
      final errorStr = e.toString().toLowerCase();
      String message;

      if (errorStr.contains('not signed in') ||
          errorStr.contains('unauthorized') ||
          errorStr.contains('401')) {
        message = 'Please sign in again.';
      } else if (errorStr.contains('row-level security') ||
          errorStr.contains('permission denied') ||
          errorStr.contains('403')) {
        message = 'Image upload was blocked. Check the $bucket storage policy.';
      } else if (errorStr.contains('bucket not found') ||
          errorStr.contains('404')) {
        message = 'The $bucket bucket was not found in Supabase.';
      } else if (errorStr.contains('socket') ||
          errorStr.contains('network') ||
          errorStr.contains('connection') ||
          errorStr.contains('timeout')) {
        message = 'Check your internet connection and try again.';
      } else {
        message = 'Image upload failed. Please try again.';
      }

      if (kDebugMode) debugPrint('StorageService.uploadImage error: $e');
      throw Exception(message);
    }
  }

  Future<String> uploadShopImage(XFile picked) =>
      uploadImage(picked, 'shop-images');
  Future<String> uploadProductImage(XFile picked) =>
      uploadImage(picked, 'product-images');
}
