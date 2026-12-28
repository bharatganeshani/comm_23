import 'package:flutter/material.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/validators.dart';
import '../../../features/offers/services/offer_service.dart';
import '../../../models/offer_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../l10n/app_localizations.dart';

class OfferFormScreen extends StatefulWidget {
  const OfferFormScreen({
    super.key,
    required this.shopId,
    this.offer,
  });

  final String shopId;
  final OfferModel? offer;

  @override
  State<OfferFormScreen> createState() => _OfferFormScreenState();
}

class _OfferFormScreenState extends State<OfferFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _discountController = TextEditingController();

  DateTime _validUntil = DateTime.now().add(const Duration(days: 7));
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.offer != null) {
      _titleController.text = widget.offer!.title;
      _descriptionController.text = widget.offer!.description;
      _discountController.text = widget.offer!.discount;
      _validUntil = widget.offer!.validUntil;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _discountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _validUntil,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _validUntil = picked);
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final offerService = OfferService();
      final cs = Theme.of(context).colorScheme;

      if (widget.offer == null) {
        await offerService.addOffer(
          shopId: widget.shopId,
          title: _titleController.text.trim(),
          discount: _discountController.text.trim(),
          validUntil: _validUntil,
          description: _descriptionController.text.trim(),
        );
      } else {
        await offerService.updateOffer(
          offerId: widget.offer!.id,
          shopId: widget.shopId,
          title: _titleController.text.trim(),
          discount: _discountController.text.trim(),
          validUntil: _validUntil,
          description: _descriptionController.text.trim(),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.offer == null
                ? l10n.offerCreatedSuccess
                : l10n.offerUpdatedSuccess),
            backgroundColor: cs.primary,
          ),
        );
        Navigator.of(context).pop(true);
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
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final isEditing = widget.offer != null;

    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: Text(
          isEditing ? l10n.offerEdit : l10n.offerAddAction,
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
            AppTextField(
              controller: _titleController,
              label: l10n.offerTitleLabel,
              hint: l10n.offerTitleHint,
              prefixIcon: Icons.local_offer_outlined,
              validator: (v) => AppValidators.requiredField(v, l10n.offerTitleRequired, l10n: l10n),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _discountController,
              label: l10n.offerDiscountLabel,
              hint: l10n.offerDiscountHint,
              prefixIcon: Icons.percent_outlined,
              validator: (v) => AppValidators.requiredField(v, l10n.offerDiscountLabel, l10n: l10n),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _descriptionController,
              label: l10n.offerDescriptionOptional,
              hint: l10n.offerTermsHint,
              prefixIcon: Icons.description_outlined,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Theme.of(context).colorScheme.outline, width: 0.5),
              ),
              child: ListTile(
                leading: Icon(Icons.calendar_today_outlined, color: Theme.of(context).colorScheme.primary),
                title: Text(
                  l10n.offerValidUntil,
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontFamily: 'InstrumentSans'),
                ),
                subtitle: Text(
                  AppFormatters.formatDate(_validUntil),
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontFamily: 'InstrumentSans'),
                ),
                trailing: TextButton(
                  onPressed: _pickDate,
                  child: Text(
                    l10n.commonChange,
                    style: TextStyle(color: Theme.of(context).colorScheme.primary, fontFamily: 'InstrumentSans'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AppButton(
              label: isEditing ? l10n.offerUpdate : l10n.offerAddAction,
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
