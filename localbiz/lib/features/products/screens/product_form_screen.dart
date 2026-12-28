import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/utils/validators.dart';
import '../../../features/products/services/product_service.dart';
import '../../../models/product_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, required this.shopId, this.product});

  final String shopId;
  final ProductModel? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

String _displayProductCategory(String category, AppLocalizations l10n) => switch (category) {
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

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();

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
  Uint8List? _pickedImageBytes;
  bool _isAvailable = true;
  bool _isSaving = false;
  bool _isUploadingImage = false;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.productName;
      _descriptionController.text = widget.product!.description;
      _priceController.text = widget.product!.price.toString();
      _categoryController.text = widget.product!.category;
      _imageUrl = widget.product!.imageUrl;
      _isAvailable = widget.product!.isAvailable;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final l10n = AppLocalizations.of(context);
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      setState(() {
        _pickedImage = picked;
        _pickedImageBytes = bytes;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.productImageSelected)),
      );
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    if (_isSaving) return;

    setState(() => _isSaving = true);
    final cs = Theme.of(context).colorScheme;

    try {
      final storageService = StorageService();
      String? finalImageUrl = _imageUrl;

      if (_pickedImage != null) {
        if (!mounted) return;
        setState(() => _isUploadingImage = true);
        try {
          finalImageUrl = await storageService.uploadProductImage(
            _pickedImage!,
          );
        } on Exception catch (e) {
          if (!mounted) return;
          final message = l10n.commonOperationFailed;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: cs.error),
          );
          return;
        } finally {
          if (mounted) setState(() => _isUploadingImage = false);
        }
      }

      final productService = ProductService();
      final price = double.parse(_priceController.text.trim());

      if (widget.product == null) {
        await productService.createProduct(
          shopId: widget.shopId,
          productName: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: price,
          category: _categoryController.text,
          imageUrl: finalImageUrl,
          isAvailable: _isAvailable,
        );
      } else {
        await productService.updateProduct(
          productId: widget.product!.id,
          shopId: widget.shopId,
          productName: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: price,
          category: _categoryController.text,
          imageUrl: finalImageUrl,
          isAvailable: _isAvailable,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.product == null
                  ? l10n.productCreatedSuccess
                  : l10n.productUpdatedSuccess,
            ),
            backgroundColor: cs.primary,
          ),
        );
        Navigator.of(context).pop(true);
      }
    } on Exception catch (e) {
      if (!mounted) return;
      String message;
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('row-level security') ||
          errorStr.contains('permission denied')) {
        message = l10n.productSaveBlocked;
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
      debugPrint('Product save error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _isUploadingImage = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isEditing = widget.product != null;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          isEditing ? l10n.productEdit : l10n.productAdd,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
            if (_isUploadingImage) ...[
              Row(
                children: [
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.productUploadProgress,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            if (_pickedImageBytes != null || _imageUrl != null) ...[
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: _pickedImageBytes != null
                        ? Image.memory(
                            _pickedImageBytes!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            _imageUrl!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 200,
                              color: cs.surfaceContainerHighest,
                              child: Icon(
                                Icons.broken_image,
                                size: 48,
                                color: cs.onSurfaceVariant,
                              ),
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
                label: Text(l10n.productAddImage),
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
            ],
            AppTextField(
              controller: _nameController,
              label: l10n.productNameLabel,
              hint: l10n.productNameHint,
              prefixIcon: Icons.inventory_2_outlined,
              validator: (v) => AppValidators.requiredField(v, l10n.productRequiredName, l10n: l10n),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _descriptionController,
              label: l10n.productDescriptionLabel,
              hint: l10n.productDescriptionHint,
              prefixIcon: Icons.description_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _priceController,
              label: l10n.productPriceLabel,
              hint: 'e.g., 299.99',
              prefixIcon: Icons.currency_rupee_outlined,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) => AppValidators.price(v, l10n),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categories.contains(_categoryController.text)
                  ? _categoryController.text
                  : null,
              decoration: InputDecoration(
                labelText: l10n.shopCategoryLabel,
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
              ),
              items: _categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(
                    _displayProductCategory(cat, l10n),
                    style: TextStyle(
                      color: cs.onSurface,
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
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: Text(
                l10n.productAvailabilityLabel,
                style: TextStyle(
                  color: cs.onSurface,
                  fontFamily: 'InstrumentSans',
                ),
              ),
              subtitle: Text(
                l10n.productVisibleToCustomers,
                style: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontFamily: 'InstrumentSans',
                ),
              ),
              value: _isAvailable,
              onChanged: _isSaving
                  ? null
                  : (val) => setState(() => _isAvailable = val),
              contentPadding: EdgeInsets.zero,
              activeColor: cs.primary,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: isEditing ? l10n.productUpdate : l10n.productAdd,
              isLoading: _isSaving,
              onPressed: _isSaving ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
