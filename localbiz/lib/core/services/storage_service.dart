import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase_client.dart';

class StorageService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndUpload(String bucket) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
      );

      if (image == null) {
        return null;
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${user.id}/$timestamp.jpg';

      await supabase.storage.from(bucket).upload(
            fileName,
            image.path,
            fileOptions: const FileOptions(upsert: true),
          );

      final publicUrl = supabase.storage.from(bucket).getPublicUrl(fileName);
      return publicUrl;
    } on StorageException catch (e) {
      throw Exception('Failed to upload image: ${e.message}');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<String?> uploadProductImage({
    required File imageFile,
  }) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${user.id}/$timestamp.jpg';

      await supabase.storage.from('product-images').upload(
            fileName,
            imageFile,
            fileOptions: const FileOptions(upsert: true),
          );

      final publicUrl =
          supabase.storage.from('product-images').getPublicUrl(fileName);
      return publicUrl;
    } on StorageException catch (e) {
      throw Exception('Failed to upload image: ${e.message}');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<String?> uploadShopImage({
    required File imageFile,
    void Function(double progress)? onProgress,
  }) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '${user.id}/$timestamp.jpg';

      await supabase.storage.from('shop-images').upload(
            fileName,
            imageFile,
            fileOptions: const FileOptions(upsert: true),
          );

      if (onProgress != null) {
        onProgress(1.0);
      }

      final publicUrl =
          supabase.storage.from('shop-images').getPublicUrl(fileName);
      return publicUrl;
    } on StorageException catch (e) {
      throw Exception('Failed to upload image: ${e.message}');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to upload image: $e');
    }
  }
}