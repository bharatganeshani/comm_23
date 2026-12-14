import 'package:flutter/foundation.dart' show debugPrint;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../features/products/services/product_service.dart';
import '../../../models/product_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({
    super.key,
    required this.shopId,
    this.product,
  });

  final String shopId;
  final ProductModel? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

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
  bool _isAvailable = true;
  bool _isPopular = false;
  bool _isSaving = false;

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
      _isPopular = widget.product!.isPopular;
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
    final storageService = StorageService();
    if (!mounted) return;

    final picked = await storageService.pickImage();
    if (!mounted) return;

    if (picked != null) {
      setState(() => _pickedImage = picked);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image selected. Tap Save to upload.')),
      );
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      final storageService = StorageService();
      String? finalImageUrl = _imageUrl;

      if (_pickedImage != null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Uploading image...'), duration: Duration(seconds: 30)),
        );
        try {
          finalImageUrl = await storageService.uploadProductImage(_pickedImage!);
          if (!mounted) return;
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Image uploaded'), backgroundColor: AppColors.success),
          );
        } on Exception catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.toString()), backgroundColor: AppColors.error),
          );
          return;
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
          isPopular: _isPopular,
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
          isPopular: _isPopular,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.product == null
                ? 'Product created successfully'
                : 'Product updated successfully'),
            backgroundColor: AppColors.navy,
          ),
        );
        Navigator.of(context).pop(true);
      }
    } on Exception catch (e) {
      if (!mounted) return;
      String message;
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('row-level security') || errorStr.contains('permission denied')) {
        message = 'Save was blocked. Check the database policies for products.';
      } else if (errorStr.contains('network') || errorStr.contains('socket') || errorStr.contains('connection')) {
        message = 'Check your internet connection and try again.';
      } else {
        message = 'Save failed: $e';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.error),
      );
      debugPrint('Product save error: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Product' : 'Add Product',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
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
                        color: AppColors.background,
                        child: const Icon(Icons.broken_image, size: 48, color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: AppColors.white,
                      child: IconButton(
                        icon: const Icon(Icons.edit, size: 18),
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
                label: const Text('Add Product Image'),
              ),
              const SizedBox(height: 20),
            ],
            AppTextField(
              controller: _nameController,
              label: 'Product Name',
              hint: 'e.g., Blue T-Shirt',
              prefixIcon: Icons.inventory_2_outlined,
              validator: (v) => AppValidators.requiredField(v, 'Product name'),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Describe your product',
              prefixIcon: Icons.description_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _priceController,
              label: 'Price',
              hint: 'e.g., 299.99',
              prefixIcon: Icons.currency_rupee_outlined,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: AppValidators.price,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categories.contains(_categoryController.text)
                  ? _categoryController.text
                  : null,
              decoration: InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined, color: AppColors.slateText),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.skyBlue),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.skyBlue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.navy, width: 1.5),
                ),
                filled: true,
                fillColor: AppColors.white,
              ),
              items: _categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat, style: TextStyle(color: AppColors.navy, fontFamily: 'InstrumentSans')),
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
                'Available',
                style: TextStyle(color: AppColors.navy, fontFamily: 'InstrumentSans'),
              ),
              subtitle: Text(
                'Visible to customers',
                style: TextStyle(color: AppColors.slateText, fontFamily: 'InstrumentSans'),
              ),
              value: _isAvailable,
              onChanged: _isSaving ? null : (val) => setState(() => _isAvailable = val),
              contentPadding: EdgeInsets.zero,
              activeColor: AppColors.navy,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Popular'),
              subtitle: const Text('Mark as popular product'),
              value: _isPopular,
              onChanged: (val) => setState(() => _isPopular = val),
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primary,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: isEditing ? 'Update Product' : 'Add Product',
              isLoading: _isSaving,
              onPressed: _isSaving ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}