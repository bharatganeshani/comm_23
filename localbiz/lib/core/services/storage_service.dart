import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import '../services/supabase_client.dart';

class StorageService {
  final ImagePicker _picker = ImagePicker();
  bool _isUploading = false;

  Future<String?> pickAndUpload(String bucket) async {
    if (_isUploading) return null;
    _isUploading = true;

    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (picked == null) return null; // user cancelled

      final userId = supabase.auth.currentUser!.id;
      final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage.from(bucket).upload(path, File(picked.path));
      return supabase.storage.from(bucket).getPublicUrl(path);
    } on Exception catch (e) {
      debugPrint('StorageService.pickAndUpload error: $e');
      rethrow;
    } finally {
      _isUploading = false;
    }
  }
}
