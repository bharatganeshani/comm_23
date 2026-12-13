import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import '../../../core/services/storage_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';

class CreateEditShopScreen extends StatefulWidget {
  const CreateEditShopScreen({super.key, this.shop});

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
  bool _isLoading = false;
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
              const SnackBar(content: Text('Location permission denied')),
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Location permissions permanently denied'),
            ),
          );
        }
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      if (mounted) {
        // Reverse geocode to get address from coordinates
        final geocoding = Geocoding();
        final placemarks = await geocoding.placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          final address = [
            place.street,
            place.subLocality,
            place.locality,
            place.administrativeArea,
            place.postalCode,
            place.country,
          ].where((e) => e != null && e.isNotEmpty).join(', ');
          
          setState(() {
            _addressController.text = address;
          });
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Address filled from current location')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to get location: $e')));
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _pickImage() async {
    final storageService = StorageService();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Uploading image...'), duration: Duration(seconds: 30)),
    );
    try {
      final url = await storageService.pickAndUpload('shop-images');
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      if (url != null) {
        setState(() => _imageUrl = url);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Image uploaded'), backgroundColor: AppColors.success),
        );
      } else {
        // User cancelled the picker
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      String message;
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('row-level security') || errorStr.contains('permission denied')) {
        message = 'Upload blocked by storage policy. Contact admin.';
      } else if (errorStr.contains('bucket not found')) {
        message = 'Storage bucket "shop-images" not found.';
      } else if (errorStr.contains('socket') || errorStr.contains('network') || errorStr.contains('connection')) {
        message = 'Check your internet connection and try again.';
      } else if (errorStr.contains('file') || errorStr.contains('path')) {
        message = 'Could not read the selected image file.';
      } else if (errorStr.contains('timeout')) {
        message = 'Upload timed out. Please try again.';
      } else {
        message = 'Image upload failed. Please try again.';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.error),
      );
      debugPrint('Image upload error: $e');
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final profile = authProvider.profile;
    if (profile == null) return;

    setState(() => _isLoading = true);

    try {
      final shopService = ShopService();

      if (widget.shop == null) {
        await shopService.createShop(
          ownerId: profile.id,
          shopName: _nameController.text.trim(),
          category: _categoryController.text,
          description: _descriptionController.text.trim(),
          address: _addressController.text.trim(),
          contactNumber: _contactController.text.trim(),
          imageUrl: _imageUrl,
        );
      } else {
        await shopService.updateShop(
          shopId: widget.shop!.id,
          ownerId: profile.id,
          shopName: _nameController.text.trim(),
          category: _categoryController.text,
          description: _descriptionController.text.trim(),
          address: _addressController.text.trim(),
          contactNumber: _contactController.text.trim(),
          imageUrl: _imageUrl,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.shop == null
                  ? 'Shop created successfully'
                  : 'Shop updated successfully',
            ),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.of(context).pop(true);
      }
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
        SnackBar(content: Text(message), backgroundColor: AppColors.error),
      );
      debugPrint('Shop save error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.shop != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Shop' : 'Create Shop')),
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
                        color: AppColors.background,
                        child: const Icon(Icons.broken_image, size: 48, color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: AppColors.surface,
                      child: IconButton(
                        icon: const Icon(Icons.edit, size: 18),
                        onPressed: _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ] else ...[
              OutlinedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text('Add Shop Image'),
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
                prefixIcon: const Icon(Icons.category_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: _categories.map((cat) {
                return DropdownMenuItem(value: cat, child: Text(cat));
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
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.gps_fixed),
              label: Text(
                _isGettingLocation ? 'Getting location...' : 'Use my location',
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
              label: isEditing ? 'Update Shop' : 'Create Shop',
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
