import 'dart:io';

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
  bool _isAvailable = true;
  bool _isPopular = false;
  bool _isLoading = false;
  bool _isUploading = false;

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
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );

    if (image == null) return;

    setState(() => _isUploading = true);

    try {
      final url = await storageService.uploadProductImage(
        imageFile: File(image.path),
      );
      if (url != null && mounted) {
        setState(() => _imageUrl = url);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload image: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final productService = ProductService();
      final price = double.parse(_priceController.text.trim());

      if (widget.product == null) {
        await productService.createProduct(
          shopId: widget.shopId,
          productName: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: price,
          category: _categoryController.text,
          imageUrl: _imageUrl,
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
          imageUrl: _imageUrl,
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
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Product' : 'Add Product'),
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
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: AppColors.surface,
                      child: IconButton(
                        icon: const Icon(Icons.edit, size: 18),
                        onPressed: _isUploading ? null : _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ] else ...[
              OutlinedButton.icon(
                onPressed: _isUploading ? null : _pickImage,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text('Add Product Image'),
              ),
              const SizedBox(height: 20),
            ],
            if (_isUploading) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              Text(
                'Uploading image...',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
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
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _priceController,
              label: 'Price',
              hint: 'e.g., 299.99',
              prefixIcon: Icons.currency_rupee_outlined,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: AppValidators.price,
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
            SwitchListTile(
              title: const Text('Available'),
              subtitle: const Text('Visible to customers'),
              value: _isAvailable,
              onChanged: (val) => setState(() => _isAvailable = val),
              contentPadding: EdgeInsets.zero,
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
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
