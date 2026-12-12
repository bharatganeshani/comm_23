import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/supabase_client.dart';

class StorageService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndUpload(String bucket) async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (picked == null) return null; // user cancelled

    final userId = supabase.auth.currentUser!.id;
    final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';

    await supabase.storage.from(bucket).upload(path, File(picked.path));
    return supabase.storage.from(bucket).getPublicUrl(path);
  }
}
