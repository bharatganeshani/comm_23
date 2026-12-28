import 'package:flutter/material.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/validators.dart';
import '../../../core/services/interaction_service.dart';
import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../models/enquiry_model.dart';
import '../../../models/enquiry_reply_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

class EnquiryThreadScreen extends StatefulWidget {
  const EnquiryThreadScreen({
    super.key,
    required this.enquiry,
    this.isVendor = false,
  });

  final EnquiryModel enquiry;
  final bool isVendor;

  @override
  State<EnquiryThreadScreen> createState() => _EnquiryThreadScreenState();
}

class _EnquiryThreadScreenState extends State<EnquiryThreadScreen> {
  final EnquiryService _enquiryService = EnquiryService();
  final InteractionService _interactionService = InteractionService();

  final _replyController = TextEditingController();
  late final Stream<List<EnquiryReplyModel>> _repliesStream;
  bool _isSendingReply = false;

  @override
  void initState() {
    super.initState();
    _repliesStream = _enquiryService.repliesFor(widget.enquiry.id);
  }

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  Future<void> _sendReply() async {
    final message = _replyController.text.trim();
    final validationError = AppValidators.replyMessage(message, AppLocalizations.of(context));
    if (validationError != null) return;

    setState(() => _isSendingReply = true);
    final l10n = AppLocalizations.of(context);

    try {
      await _enquiryService.sendMessage(
        widget.enquiry.id,
        message,
        isVendor: widget.isVendor,
      );
      _replyController.clear();

      if (widget.isVendor) {
        try {
          await _interactionService.logEnquiry(
            shopId: widget.enquiry.shopId,
            vendorId: widget.enquiry.vendorId,
            productId: widget.enquiry.productId,
          );
        } catch (_) {
          // The message is already saved, so analytics failures are non-blocking.
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.isVendor ? l10n.threadReplySent : l10n.threadMessageSent),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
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
      if (mounted) setState(() => _isSendingReply = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.enquiry.productName != null
              ? widget.enquiry.productName!
              : (widget.enquiry.shopName ?? l10n.threadTitleFallback),
          style: tt.titleLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: tt.titleLarge?.color,
          ),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: widget.enquiry.status == EnquiryStatus.replied
                    ? cs.primary
                    : cs.outline,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              widget.enquiry.status == EnquiryStatus.replied
                  ? l10n.threadReplied
                  : l10n.threadOpen,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                fontFamily: 'InstrumentSans',
                color: widget.enquiry.status == EnquiryStatus.replied
                    ? cs.primary
                    : tt.bodySmall?.color,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<EnquiryReplyModel>>(
              stream: _repliesStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LoadingView();
                }
                if (snapshot.hasError) {
                  return EmptyStateCard(
                    title: l10n.threadLoadFailed,
                    subtitle: l10n.commonOperationFailed,
                  );
                }

                final replies = snapshot.data ?? [];

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _EnquiryBubble(
                      message: widget.enquiry.message,
                      time: widget.enquiry.createdAt,
                      isFromVendor: false,
                      senderLabel: widget.isVendor ? l10n.threadCustomer : l10n.threadYou,
                      productName: widget.enquiry.productName,
                    ),
                    ...replies.map(
                      (reply) => _ReplyBubble(
                        message: reply.message,
                        time: reply.createdAt,
                        isFromVendor: reply.senderRole == 'vendor',
                        senderLabel: reply.senderRole ==
                                (widget.isVendor ? 'vendor' : 'customer')
                            ? 'You'
                            : reply.senderRole == 'vendor'
                            ? (widget.enquiry.shopName ?? l10n.threadShopOwner)
                            : l10n.threadCustomer,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          _buildReplyInput(),
        ],
      ),
    );
  }

  Widget _buildReplyInput() {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 12,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _replyController,
                maxLines: 3,
                maxLength: 500,
                minLines: 1,
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontFamily: 'InstrumentSans',
                ),
                decoration: InputDecoration(
                  hintText: widget.isVendor
                      ? l10n.threadReplyHint
                      : l10n.threadMessageHint,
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
                  filled: true,
                  fillColor: Theme.of(context).cardTheme.color,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${_replyController.text.length}/500',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    fontFamily: 'InstrumentSans',
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed:
                        _isSendingReply || _replyController.text.trim().isEmpty
                        ? null
                        : _sendReply,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(44, 44),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: _isSendingReply
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          )
                        : const Icon(Icons.send_rounded),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EnquiryBubble extends StatelessWidget {
  const _EnquiryBubble({
    required this.message,
    required this.time,
    required this.senderLabel,
    this.isFromVendor = false,
    this.productName,
  });

  final String message;
  final DateTime time;
  final String senderLabel;
  final bool isFromVendor;
  final String? productName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: isFromVendor
                    ? cs.primaryContainer
                    : cs.secondaryContainer,
                child: Icon(
                  isFromVendor ? Icons.storefront : Icons.person,
                  size: 16,
                  color: isFromVendor
                      ? cs.onPrimaryContainer
                      : cs.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      senderLabel,
                      style: tt.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontFamily: 'InstrumentSans',
                        color: isFromVendor ? cs.primary : cs.secondary,
                      ),
                    ),
                    if (productName != null) ...[
                      Text(
                        l10n.threadAboutProduct(productName!),
                        style: tt.bodySmall?.copyWith(
                          color: tt.bodySmall?.color,
                          fontFamily: 'InstrumentSans',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Text(
                AppFormatters.formatDateTime(time.toLocal()),
                style: tt.bodySmall?.copyWith(
                  color: tt.bodySmall?.color,
                  fontFamily: 'InstrumentSans',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFromVendor
                  ? cs.primaryContainer
                  : cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message,
              style: TextStyle(
                color: isFromVendor ? cs.onPrimaryContainer : cs.onSurface,
                fontFamily: 'InstrumentSans',
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplyBubble extends StatelessWidget {
  const _ReplyBubble({
    required this.message,
    required this.time,
    required this.senderLabel,
    required this.isFromVendor,
  });

  final String message;
  final DateTime time;
  final String senderLabel;
  final bool isFromVendor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: isFromVendor
                    ? cs.primaryContainer
                    : cs.secondaryContainer,
                child: Icon(
                  isFromVendor ? Icons.storefront : Icons.person,
                  size: 16,
                  color: isFromVendor
                      ? cs.onPrimaryContainer
                      : cs.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  senderLabel,
                  style: tt.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'InstrumentSans',
                    color: isFromVendor ? cs.primary : cs.secondary,
                  ),
                ),
              ),
              Text(
                AppFormatters.formatDateTime(time.toLocal()),
                style: tt.bodySmall?.copyWith(
                  color: tt.bodySmall?.color,
                  fontFamily: 'InstrumentSans',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFromVendor
                  ? cs.primaryContainer
                  : cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message,
              style: TextStyle(
                color: isFromVendor ? cs.onPrimaryContainer : cs.onSurface,
                fontFamily: 'InstrumentSans',
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
