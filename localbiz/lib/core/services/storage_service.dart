import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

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
      // Windows' image_picker implementation ignores maxWidth, maxHeight,
      // and imageQuality, so resize and re-encode here on every platform.
      final imageBytes = await _resizeForUpload(await picked.readAsBytes());
      const maxImageBytes = 10 * 1024 * 1024;
      if (imageBytes.length > maxImageBytes) {
        throw Exception('Image is larger than the 10 MB upload limit.');
      }

      const mimeType = 'image/png';
      final path = '$userId/${DateTime.now().millisecondsSinceEpoch}.png';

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
      throw Exception(
        'Image upload timed out. Check your connection and try again.',
      );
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

  Future<Uint8List> _resizeForUpload(Uint8List sourceBytes) async {
    const maxDimension = 1024;
    final sourceCodec = await ui.instantiateImageCodec(sourceBytes);
    ui.Codec? resizedCodec;
    ui.Image? sourceImage;
    ui.Image? resizedImage;

    try {
      sourceImage = (await sourceCodec.getNextFrame()).image;
      final scale =
          maxDimension /
          (sourceImage.width > sourceImage.height
              ? sourceImage.width
              : sourceImage.height);
      var imageForUpload = sourceImage;

      if (scale < 1) {
        resizedCodec = await ui.instantiateImageCodec(
          sourceBytes,
          targetWidth: (sourceImage.width * scale).round().clamp(
            1,
            maxDimension,
          ),
          targetHeight: (sourceImage.height * scale).round().clamp(
            1,
            maxDimension,
          ),
          allowUpscaling: false,
        );
        resizedImage = (await resizedCodec.getNextFrame()).image;
        imageForUpload = resizedImage;
      }

      final pngData = await imageForUpload.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (pngData == null) {
        throw Exception('Could not prepare this image for upload.');
      }
      return pngData.buffer.asUint8List(
        pngData.offsetInBytes,
        pngData.lengthInBytes,
      );
    } finally {
      resizedImage?.dispose();
      sourceImage?.dispose();
      resizedCodec?.dispose();
      sourceCodec.dispose();
    }
  }
}
