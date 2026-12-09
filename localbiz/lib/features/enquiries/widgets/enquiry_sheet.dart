import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/interaction_service.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';

class EnquirySheet extends StatefulWidget {
  const EnquirySheet({
    super.key,
    required this.shopId,
    required this.vendorId,
    required this.customerId,
    this.productId,
    this.productName,
    this.shopName,
  });

  final String shopId;
  final String vendorId;
  final String customerId;
  final String? productId;
  final String? productName;
  final String? shopName;

  @override
  State<EnquirySheet> createState() => _EnquirySheetState();
}

class _EnquirySheetState extends State<EnquirySheet> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final enquiryService = EnquiryService();
      final interactionService = InteractionService();

      await enquiryService.sendEnquiry(
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        customerId: widget.customerId,
        message: _messageController.text.trim(),
        productId: widget.productId,
      );

      await interactionService.logInteraction(
        eventType: 'enquiry',
        shopId: widget.shopId,
        vendorId: widget.vendorId,
        productId: widget.productId,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Enquiry sent successfully'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send enquiry: $e'),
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
    final title = widget.productName != null
        ? 'Enquire about ${widget.productName}'
        : 'Enquire about ${widget.shopName ?? 'this shop'}';

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Your message will be sent directly to the vendor.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _messageController,
              label: 'Message',
              hint: 'Write your enquiry here (10-500 characters)',
              prefixIcon: Icons.message_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Message is required';
                }
                if (v.trim().length < 10) {
                  return 'Message must be at least 10 characters';
                }
                if (v.trim().length > 500) {
                  return 'Message must not exceed 500 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AppButton(
              label: 'Send Enquiry',
              isLoading: _isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}