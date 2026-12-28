import 'package:flutter/material.dart';

import '../../../core/services/interaction_service.dart';
import '../../../core/utils/validators.dart';
import '../../../l10n/app_localizations.dart';
import '../../../features/enquiries/services/enquiry_service.dart';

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

      try {
        await interactionService.logEnquiry(
          shopId: widget.shopId,
          vendorId: widget.vendorId,
          productId: widget.productId,
        );
      } catch (_) {
        // The enquiry is already saved; analytics should not make it look lost.
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        final messenger = ScaffoldMessenger.of(context);
        final successColor = Theme.of(context).colorScheme.primary;
        Navigator.of(context).pop();
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.enquirySent(widget.shopName ?? l10n.shopGeneric)),
            backgroundColor: successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.commonOperationFailed),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shopName = widget.shopName ?? l10n.shopGeneric;
    final title = widget.productName != null
        ? l10n.enquiryAtShop(shopName)
        : l10n.enquiryAtShop(shopName);
    final subtitle = widget.productName != null
        ? l10n.enquiryAboutProduct(widget.productName!)
        : l10n.enquiryGeneral;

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
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color,
                fontFamily: 'InstrumentSans',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              maxLength: 500,
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge?.color,
                fontFamily: 'InstrumentSans',
              ),
              decoration: InputDecoration(
                hintText: l10n.enquiryHint,
                hintStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                  fontFamily: 'InstrumentSans',
                ),
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color:
                        Theme.of(context).dividerTheme.color ??
                        Colors.transparent,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color:
                        Theme.of(context).dividerTheme.color ??
                        Colors.transparent,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  ),
                ),
                filled: true,
                fillColor: Theme.of(context).cardTheme.color,
              ),
              validator: (v) => AppValidators.enquiryMessage(v, l10n),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${_messageController.text.length}/500',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                  fontFamily: 'InstrumentSans',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.commonCancel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          )
                        : Text(l10n.enquirySend),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
