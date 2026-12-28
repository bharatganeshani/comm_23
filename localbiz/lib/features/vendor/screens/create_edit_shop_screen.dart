import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../core/session/session_controller.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/services/open_street_map_geocoding.dart';
import '../../../core/utils/validators.dart';
import '../../../features/vendor/services/shop_service.dart';
import '../../../models/shop_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

class CreateEditShopScreen extends StatefulWidget {
  const CreateEditShopScreen({super.key, this.shop});

  final ShopModel? shop;

  @override
  State<CreateEditShopScreen> createState() => _CreateEditShopScreenState();
}

String _displayCategory(String category, AppLocalizations l10n) => switch (category) {
  'Stationery' => l10n.categoryStationery,
  'Clothing' => l10n.categoryClothing,
  'Footwear' => l10n.categoryFootwear,
  'Electronics' => l10n.categoryElectronics,
  'Grocery' => l10n.categoryGrocery,
  'Food' => l10n.categoryFood,
  'Pharmacy' => l10n.categoryPharmacy,
  'Salon' => l10n.categorySalon,
  'Other' => l10n.categoryOther,
  _ => category,
};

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
  final OpenStreetMapGeocoding _geocoding = OpenStreetMapGeocoding();

  String get _ownerId => context.read<SessionController>().userId!;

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
    final l10n = AppLocalizations.of(context);
    setState(() => _isGettingLocation = true);

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('location_services_off');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('location_permission_denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'location_permission_blocked',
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
        if (kIsWeb) {
          address =
              await _geocoding.reverse(position.latitude, position.longitude) ??
              '';
        } else {
          final placemarks = await Geocoding().placemarkFromCoordinates(
            position.latitude,
            position.longitude,
          );
          if (placemarks.isNotEmpty) {
            final place = placemarks.first;
            address = [
              place.street,
              place.subLocality,
              place.locality,
              place.administrativeArea,
              place.postalCode,
              place.country,
            ].where((e) => e?.isNotEmpty ?? false).join(', ');
          }
        }
      } catch (_) {
        // Browser location can work even when native reverse geocoding is unavailable.
      }
      if (!mounted) return;

      _settingAddressFromLocation = true;
      _addressController.text = address.isNotEmpty
          ? address
          : l10n.shopCurrentLocation(
              '${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)}',
            );
      _settingAddressFromLocation = false;
      _latitude = position.latitude;
      _longitude = position.longitude;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            address.isEmpty
                ? l10n.shopCoordinatesCaptured
                : l10n.shopLocationAdded,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        final error = e.toString();
        final message = e is TimeoutException
            ? l10n.shopLocationTimeout
            : error.contains('location_services_off')
            ? l10n.shopTurnOnLocation
            : error.contains('location_permission_blocked')
            ? l10n.shopLocationBlocked
            : error.contains('location_permission_denied')
            ? l10n.shopLocationDenied
            : l10n.shopLocationUnavailable;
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

  Future<void> _pickImages() async {
    final l10n = AppLocalizations.of(context);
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
            content: Text(l10n.commonOperationFailed),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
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
        ownerId: _ownerId,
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
          ownerId: _ownerId,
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
          ownerId: _ownerId,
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
                ? l10n.shopCreatedSuccess
                : l10n.shopUpdatedSuccess,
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
        message = l10n.shopSaveBlocked;
      } else if (errorStr.contains('network') ||
          errorStr.contains('socket') ||
          errorStr.contains('connection')) {
        message = l10n.commonNetworkRetry;
      } else {
        message = l10n.commonOperationFailed;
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
    final l10n = AppLocalizations.of(context);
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
                tooltip: l10n.shopRemovePhoto,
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
    final l10n = AppLocalizations.of(context);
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
                      l10n.shopPreviewLabel,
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
                        l10n.shopPhotosAdded(shop.imageUrls.length.toString()),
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
                  child: Text(l10n.shopLooksGood),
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
    final l10n = AppLocalizations.of(context);
    final isEditing = widget.shop != null;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          isEditing ? l10n.shopEdit : l10n.shopCreateAction,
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
                '${l10n.shopAddPhotos} (${_existingImageUrls.length + _pickedImages.length}/10)',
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
              label: l10n.shopNameLabel,
              hint: l10n.shopNameHint,
              prefixIcon: Icons.storefront_outlined,
              validator: (v) => AppValidators.requiredField(v, l10n.shopNameLabel, l10n: l10n),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categories.contains(_categoryController.text)
                  ? _categoryController.text
                  : null,
              decoration: InputDecoration(
                labelText: l10n.shopCategory,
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
                    _displayCategory(cat, l10n),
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
              validator: (v) => AppValidators.requiredField(v, l10n.shopCategoryLabel, l10n: l10n),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _descriptionController,
              label: l10n.shopDescriptionLabel,
              hint: l10n.shopDescriptionHint,
              prefixIcon: Icons.description_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _addressController,
              label: l10n.shopAddressLabel,
              hint: l10n.shopAddressHint,
              prefixIcon: Icons.location_on_outlined,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                l10n.shopAddressInstruction,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: cs.onSurfaceVariant),
              ),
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
                _isGettingLocation ? l10n.shopGettingLocation : l10n.shopUseMyLocation,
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
            const SizedBox(height: 16),
            AppTextField(
              controller: _contactController,
              label: l10n.shopContactLabel,
              hint: '+91 98765 43210',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: (v) => AppValidators.phone(v, l10n),
            ),
            const SizedBox(height: 24),
            AppButton(
              label: widget.shop == null ? l10n.shopCreateAction : l10n.shopUpdateAction,
              isLoading: _isSaving,
              onPressed: _isSaving ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
