import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/services/maps_api_status.dart';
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

  final List<String> _existingImageUrls = [];
  final List<XFile> _pickedImages = [];
  final List<Uint8List> _pickedImageBytes = [];
  double? _latitude;
  double? _longitude;
  bool _settingAddressFromLocation = false;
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
      _existingImageUrls.addAll(
        widget.shop!.imageUrls.isNotEmpty
            ? widget.shop!.imageUrls
            : (widget.shop!.imageUrl == null ? [] : [widget.shop!.imageUrl!]),
      );
      _latitude = widget.shop!.latitude;
      _longitude = widget.shop!.longitude;
    }
    _addressController.addListener(_onAddressChanged);
  }

  @override
  void dispose() {
    _addressController.removeListener(_onAddressChanged);
    _nameController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _onAddressChanged() {
    if (_settingAddressFromLocation) return;
    _latitude = null;
    _longitude = null;
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isGettingLocation = true);

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Location services are turned off.');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permission was denied.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Location permission is blocked. Enable it in your browser or system settings.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );

      if (!mounted) return;
      String address = '';
      try {
        final placemarks = await Geocoding().placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks?.isNotEmpty ?? false) {
          final place = placemarks!.first;
          address = [
            place.street,
            place.subLocality,
            place.locality,
            place.administrativeArea,
            place.postalCode,
            place.country,
          ].where((e) => e?.isNotEmpty ?? false).join(', ');
        }
      } catch (_) {
        // Browser location can work even when native reverse geocoding is unavailable.
      }
      if (!mounted) return;

      _settingAddressFromLocation = true;
      _addressController.text = address.isNotEmpty
          ? address
          : 'Current location (${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)})';
      _settingAddressFromLocation = false;
      _latitude = position.latitude;
      _longitude = position.longitude;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            address.isEmpty
                ? 'Coordinates captured. Add a street address if you want it shown to customers.'
                : 'Location added to your shop.',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        final message = e is TimeoutException
            ? 'Location timed out. Allow location access in your browser/device settings and try again.'
            : e.toString().contains('Location services are turned off')
            ? 'Turn on location services, then try again.'
            : e.toString().contains('Location permission')
            ? e.toString().replaceFirst('Exception: ', '')
            : 'Could not get location. Allow location access in your browser/device settings. On web, use localhost or HTTPS.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _chooseLocationOnMap() async {
    if (kIsWeb && !MapsApiStatus.isReady) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            MapsApiStatus.errorMessage ??
                'Google Maps is not configured for this web app.',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    LatLng? selectedLocation = _latitude != null && _longitude != null
        ? LatLng(_latitude!, _longitude!)
        : null;
    final initialPosition = selectedLocation ?? const LatLng(12.9716, 77.5946);
    final result = await showDialog<LatLng>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680, maxHeight: 620),
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width * .9,
              height: MediaQuery.sizeOf(context).height * .72,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Pin your shop location',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Move the map and tap the shop entrance to place its pin.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: initialPosition,
                            zoom: selectedLocation == null ? 12 : 16,
                          ),
                          markers: selectedLocation == null
                              ? const {}
                              : {
                                  Marker(
                                    markerId: const MarkerId('shop-location'),
                                    position: selectedLocation!,
                                  ),
                                },
                          onTap: (position) =>
                              setDialogState(() => selectedLocation = position),
                          myLocationButtonEnabled: true,
                          zoomControlsEnabled: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: selectedLocation == null
                              ? null
                              : () =>
                                    Navigator.of(dialogContext)
                                        .pop(selectedLocation),
                          child: const Text('Use this pin'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (result == null || !mounted) return;
    setState(() {
      _latitude = result.latitude;
      _longitude = result.longitude;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Shop pin saved. It will appear on the customer map.'),
      ),
    );
  }

  Future<void> _pickImages() async {
    final remaining = 10 - _existingImageUrls.length - _pickedImages.length;
    if (remaining <= 0) return;
    try {
      final picked = await ImagePicker().pickMultiImage(
        imageQuality: 80,
        maxWidth: 1600,
        limit: remaining,
      );
      final additions = picked.take(remaining).toList();
      final bytes = await Future.wait(
        additions.map((image) => image.readAsBytes()),
      );
      if (mounted && additions.isNotEmpty) {
        setState(() {
          _pickedImages.addAll(additions);
          _pickedImageBytes.addAll(bytes);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open or read that image: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final cs = Theme.of(context).colorScheme;

    try {
      final imageUrls = [..._existingImageUrls];
      final storage = StorageService();
      for (final image in _pickedImages) {
        imageUrls.add(await storage.uploadShopImage(image));
      }
      final imageUrl = imageUrls.isEmpty ? null : imageUrls.first;

      final shop = ShopModel(
        id: widget.shop?.id ?? '',
        ownerId: widget.profile.id,
        shopName: _nameController.text.trim(),
        category: _categoryController.text.trim(),
        description: _descriptionController.text.trim(),
        address: _addressController.text.trim(),
        contactNumber: _contactController.text.trim(),
        imageUrl: imageUrl,
        latitude: _latitude,
        longitude: _longitude,
        isActive: true,
        createdAt: widget.shop?.createdAt ?? DateTime.now(),
      );

      final shopService = ShopService();
      ShopModel savedShop;
      if (widget.shop == null) {
        savedShop = await shopService.createShop(
          ownerId: widget.profile.id,
          shopName: shop.shopName,
          category: shop.category,
          description: shop.description,
          address: shop.address,
          contactNumber: shop.contactNumber,
          imageUrl: shop.imageUrl,
          imageUrls: imageUrls,
          latitude: _latitude,
          longitude: _longitude,
        );
      } else {
        savedShop = await shopService.updateShop(
          shopId: widget.shop!.id,
          ownerId: widget.profile.id,
          shopName: shop.shopName,
          category: shop.category,
          description: shop.description,
          address: shop.address,
          contactNumber: shop.contactNumber,
          imageUrl: shop.imageUrl,
          imageUrls: imageUrls,
          latitude: _latitude,
          longitude: _longitude,
        );
      }

      if (!mounted) return;
      if (widget.shop == null) {
        await _showShopCardPreview(savedShop);
        if (!mounted) return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.shop == null
                ? 'Shop created successfully'
                : 'Shop updated successfully',
          ),
          backgroundColor: cs.primary,
        ),
      );
      Navigator.of(context).pop(true);
    } on Exception catch (e) {
      if (!mounted) return;
      String message;
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('row-level security') ||
          errorStr.contains('permission denied')) {
        message = 'Save was blocked. Check the database policies for shops.';
      } else if (errorStr.contains('network') ||
          errorStr.contains('socket') ||
          errorStr.contains('connection')) {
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

  Widget _shopPhotoTile({
    required Widget child,
    required VoidCallback? onRemove,
  }) {
    return SizedBox(
      width: 92,
      height: 92,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(10), child: child),
          Positioned(
            top: 3,
            right: 3,
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.black54,
              child: IconButton(
                padding: EdgeInsets.zero,
                tooltip: 'Remove photo',
                icon: const Icon(Icons.close, size: 17, color: Colors.white),
                onPressed: onRemove,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showShopCardPreview(ShopModel shop) async {
    final cs = Theme.of(context).colorScheme;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 190,
                child: shop.imageUrl == null
                    ? ColoredBox(
                        color: cs.primaryContainer,
                        child: Icon(
                          Icons.storefront,
                          size: 64,
                          color: cs.primary,
                        ),
                      )
                    : Image.network(shop.imageUrl!, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'YOUR SHOP CARD',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 1.4,
                        color: cs.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      shop.shopName,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shop.category,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(color: cs.primary),
                    ),
                    if (shop.description.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        shop.description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (shop.address.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: cs.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Expanded(child: Text(shop.address)),
                        ],
                      ),
                    ],
                    if (shop.contactNumber.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 18,
                            color: cs.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(shop.contactNumber),
                        ],
                      ),
                    ],
                    if (shop.imageUrls.length > 1) ...[
                      const SizedBox(height: 14),
                      Text(
                        '${shop.imageUrls.length} shop photos added',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Looks good'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
            if (_existingImageUrls.isNotEmpty || _pickedImages.isNotEmpty) ...[
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (var i = 0; i < _existingImageUrls.length; i++)
                    _shopPhotoTile(
                      child: Image.network(
                        _existingImageUrls[i],
                        fit: BoxFit.cover,
                      ),
                      onRemove: _isSaving
                          ? null
                          : () =>
                                setState(() => _existingImageUrls.removeAt(i)),
                    ),
                  for (var i = 0; i < _pickedImages.length; i++)
                    _shopPhotoTile(
                      child: Image.memory(
                        _pickedImageBytes[i],
                        fit: BoxFit.cover,
                      ),
                      onRemove: _isSaving
                          ? null
                          : () => setState(() {
                              _pickedImages.removeAt(i);
                              _pickedImageBytes.removeAt(i);
                            }),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            OutlinedButton.icon(
              onPressed:
                  _isSaving ||
                      _existingImageUrls.length + _pickedImages.length >= 10
                  ? null
                  : _pickImages,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: Text(
                'Add shop photos (${_existingImageUrls.length + _pickedImages.length}/10)',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: cs.primary,
                side: BorderSide(color: cs.outline),
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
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
                prefixIcon: Icon(
                  Icons.category_outlined,
                  color: cs.onSurfaceVariant,
                ),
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
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                labelStyle: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontSize: 14,
                  fontFamily: 'InstrumentSans',
                ),
                hintStyle: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontSize: 14,
                  fontFamily: 'InstrumentSans',
                ),
              ),
              items: _categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(
                    cat,
                    style: TextStyle(
                      color: cs.onSurface,
                      fontSize: 14,
                      fontFamily: 'InstrumentSans',
                    ),
                  ),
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
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: cs.onSurface,
                      ),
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _isSaving ? null : _chooseLocationOnMap,
              icon: const Icon(Icons.add_location_alt_outlined),
              label: Text(
                _latitude != null && _longitude != null
                    ? 'Change shop pin on map'
                    : 'Choose shop location on map',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: cs.primary,
                side: BorderSide(color: cs.outline),
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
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
