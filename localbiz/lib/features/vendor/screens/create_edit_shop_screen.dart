import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../models/user_profile.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';

class CreateEditShopScreen extends StatefulWidget {
  const CreateEditShopScreen({super.key, required this.profile, this.shop});

  final UserProfile profile;
  final ShopModel? shop;

  @override
  State<CreateEditShopScreen> createState() => _CreateEditShopScreenState();
}

class _CreateEditShopScreenState extends State<CreateEditShopScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactController = TextEditingController();

  final List<String> _categories = [
    'Stationery',
    'Clothing',
    'Footwear',
    'Electronics',
    'Grocery',
    'Food',
    'Pharmacy',
    'Salon',
    'Other',
  ];

  String? _imageUrl;
  XFile? _pickedImage;
  bool _isSaving = false;
  bool _isGettingLocation = false;

  @override
  void initState() {
    super.initState();
    if (widget.shop != null) {
      _nameController.text = widget.shop!.shopName;
      _categoryController.text = widget.shop!.category;
      _descriptionController.text = widget.shop!.description;
      _addressController.text = widget.shop!.address;
      _contactController.text = widget.shop!.contactNumber;
      _imageUrl = widget.shop!.imageUrl;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isGettingLocation = true);

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Location permission denied'),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Location permissions permanently denied'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      if (!mounted) return;
      final geocoding = Geocoding();
      final placemarks = await geocoding.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks?.isNotEmpty ?? false) {
        final place = placemarks!.first;
        _addressController.text = [
          place.street,
          place.subLocality,
          place.locality,
          place.administrativeArea,
          place.postalCode,
          place.country,
        ].where((e) => e?.isNotEmpty ?? false).join(', ');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to get location: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() => _pickedImage = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final cs = Theme.of(context).colorScheme;

    try {
      String? imageUrl = _imageUrl;
      if (_pickedImage != null) {
        final storage = StorageService();
        imageUrl = await storage.uploadShopImage(_pickedImage!);
      }

      final shop = ShopModel(
        id: widget.shop?.id ?? '',
        ownerId: widget.profile.id,
        shopName: _nameController.text.trim(),
        category: _categoryController.text.trim(),
        description: _descriptionController.text.trim(),
        address: _addressController.text.trim(),
        contactNumber: _contactController.text.trim(),
        imageUrl: imageUrl,
        latitude: widget.shop?.latitude,
        longitude: widget.shop?.longitude,
        isActive: true,
        createdAt: widget.shop?.createdAt ?? DateTime.now(),
      );

      final shopService = ShopService();
      if (widget.shop == null) {
        await shopService.createShop(
          ownerId: widget.profile.id,
          shopName: shop.shopName,
          category: shop.category,
          description: shop.description,
          address: shop.address,
          contactNumber: shop.contactNumber,
          imageUrl: shop.imageUrl,
        );
      } else {
        await shopService.updateShop(
          shopId: widget.shop!.id,
          ownerId: widget.profile.id,
          shopName: shop.shopName,
          category: shop.category,
          description: shop.description,
          address: shop.address,
          contactNumber: shop.contactNumber,
          imageUrl: shop.imageUrl,
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.shop == null ? 'Shop created successfully' : 'Shop updated successfully'),
          backgroundColor: cs.primary,
        ),
      );
      Navigator.of(context).pop(true);
    } on Exception catch (e) {
      if (!mounted) return;
      String message;
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('row-level security') || errorStr.contains('permission denied')) {
        message = 'Save was blocked. Check the database policies for shops.';
      } else if (errorStr.contains('network') || errorStr.contains('socket') || errorStr.contains('connection')) {
        message = 'Check your internet connection and try again.';
      } else {
        message = 'Save failed: $e';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: cs.error),
      );
      debugPrint('Shop save error: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.shop != null;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Shop' : 'Create Shop',
          style: tt.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (_imageUrl != null) ...[
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _imageUrl!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 200,
                        color: cs.surfaceContainerHighest,
                        child: Icon(Icons.broken_image, size: 48, color: cs.onSurfaceVariant),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: cs.surface,
                      child: IconButton(
                        icon: Icon(Icons.edit, size: 18, color: cs.onSurface),
                        onPressed: _isSaving ? null : _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ] else ...[
              OutlinedButton.icon(
                onPressed: _isSaving ? null : _pickImage,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text('Add shop image'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: cs.primary,
                  side: BorderSide(color: cs.outline),
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
            ],
            AppTextField(
              controller: _nameController,
              label: 'Shop Name',
              hint: 'My Awesome Shop',
              prefixIcon: Icons.storefront_outlined,
              validator: (v) => AppValidators.requiredField(v, 'Shop name'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categories.contains(_categoryController.text)
                  ? _categoryController.text
                  : null,
              decoration: InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined, color: cs.onSurfaceVariant),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: cs.outline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: cs.outline),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: cs.primary, width: 1.5),
                ),
                filled: true,
                fillColor: cs.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                labelStyle: TextStyle(color: cs.onSurfaceVariant, fontSize: 14, fontFamily: 'InstrumentSans'),
                hintStyle: TextStyle(color: cs.onSurfaceVariant, fontSize: 14, fontFamily: 'InstrumentSans'),
              ),
              items: _categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat, style: TextStyle(color: cs.onSurface, fontSize: 14, fontFamily: 'InstrumentSans')),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _categoryController.text = val);
                }
              },
              validator: (v) => AppValidators.requiredField(v, 'Category'),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Tell customers about your shop',
              prefixIcon: Icons.description_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _addressController,
              label: 'Address',
              hint: '123 Main Street, City',
              prefixIcon: Icons.location_on_outlined,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _isGettingLocation ? null : _getCurrentLocation,
              icon: _isGettingLocation
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSurface),
                    )
                  : Icon(Icons.gps_fixed, color: cs.primary),
              label: Text(
                _isGettingLocation ? 'Getting location...' : 'Use my location',
                style: TextStyle(color: cs.primary),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: cs.primary,
                side: BorderSide(color: cs.outline),
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _contactController,
              label: 'Contact Number',
              hint: '+91 98765 43210',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: AppValidators.phone,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: widget.shop == null ? 'Create Shop' : 'Update Shop',
              isLoading: _isSaving,
              onPressed: _isSaving ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}