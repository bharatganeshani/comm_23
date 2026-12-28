import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/enquiry_model.dart';
import '../../../l10n/app_localizations.dart';

class EnquiryInboxCard extends StatelessWidget {
  const EnquiryInboxCard({
    super.key,
    required this.enquiry,
    required this.isVendor,
    required this.onTap,
  });

  final EnquiryModel enquiry;
  final bool isVendor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final isReplied = enquiry.status == EnquiryStatus.replied;
    final statusColor = isReplied ? cs.primary : cs.tertiary;
    final recipient = enquiry.shopName?.trim();
    final title = isVendor
        ? l10n.enquiryCustomerTitle
        : l10n.enquiryToShopOwner(recipient == null || recipient.isEmpty ? l10n.shopOwner : recipient);
    final statusLabel = isVendor
        ? (isReplied ? l10n.enquiryReplied : l10n.enquiryNeedsReply)
        : (isReplied ? l10n.enquiryShopReplied : l10n.enquiryAwaitingReply);
    final activityLabel = isVendor
        ? (enquiry.lastSenderRole == 'vendor' ? l10n.enquiryReplied : l10n.enquiryReceived)
        : (enquiry.lastSenderRole == 'vendor' ? l10n.enquiryShopReplied : l10n.enquirySentStatus);
    final activityTime = enquiry.lastMessageAt ?? enquiry.createdAt;

    return Material(
      color: cs.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: cs.outlineVariant),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: cs.primaryContainer,
                    child: Icon(
                      isVendor ? Icons.person_outline : Icons.storefront_outlined,
                      color: cs.onPrimaryContainer,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.titleMedium?.copyWith(
                            fontFamily: 'Fraunces',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isVendor && recipient != null && recipient.isNotEmpty)
                          Text(
                            l10n.enquiryForRecipient(recipient),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _EnquiryStatusPill(label: statusLabel, color: statusColor),
                ],
              ),
              if (enquiry.productName != null && enquiry.productName!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n.enquiryProductPrefix(enquiry.productName!),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Text(
                enquiry.lastMessage ?? enquiry.message,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: tt.bodyMedium?.copyWith(height: 1.4),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(Icons.schedule, size: 15, color: cs.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '$activityLabel ${AppFormatters.formatDateTime(activityTime.toLocal())}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EnquiryStatusPill extends StatelessWidget {
  const _EnquiryStatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class EnquiryInboxPlaceholder extends StatelessWidget {
  const EnquiryInboxPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionIcon = Icons.search,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final IconData actionIcon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: cs.primary),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: tt.titleMedium),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              onPressed: onAction,
              icon: Icon(actionIcon),
              label: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
