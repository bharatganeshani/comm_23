import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../models/enquiry_model.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

class VendorEnquiriesScreen extends StatefulWidget {
  const VendorEnquiriesScreen({super.key});

  @override
  State<VendorEnquiriesScreen> createState() => _VendorEnquiriesScreenState();
}

class _VendorEnquiriesScreenState extends State<VendorEnquiriesScreen> {
  final EnquiryService _enquiryService = EnquiryService();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final profile = authProvider.profile;

    if (profile == null) {
      return const Center(child: Text('Please sign in'));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Customer Enquiries')),
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}),
        child: StreamBuilder<List<EnquiryModel>>(
          stream: _enquiryService.enquiriesForVendor(profile.id),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const LoadingView();
            }
            if (snapshot.hasError) {
              return EmptyStateCard(
                icon: Icons.error_outline,
                title: 'Error loading enquiries',
                subtitle: snapshot.error.toString(),
              );
            }
            final enquiries = snapshot.data ?? [];
            if (enquiries.isEmpty) {
              return const EmptyStateCard(
                icon: Icons.chat_bubble_outline_rounded,
                title: 'No customer enquiries yet',
                subtitle: 'Customer messages will appear here.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: enquiries.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final enquiry = enquiries[i];
                final isReplied = enquiry.status == 'replied';
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (enquiry.shopName != null) ...[
                              Expanded(
                                child: Text(
                                  enquiry.shopName!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ] else ...[
                              const Expanded(child: SizedBox()),
                            ],
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isReplied
                                    ? AppColors.success.withValues(alpha: 0.1)
                                    : AppColors.warning.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                isReplied ? 'Replied' : 'Open',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isReplied
                                      ? AppColors.success
                                      : AppColors.warning,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (enquiry.productName != null) ...[
                          Text(
                            'Product: ${enquiry.productName}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                        ],
                        Text(
                          enquiry.message,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppFormatters.formatDate(enquiry.createdAt),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        if (!isReplied)
                          Align(
                            alignment: Alignment.centerRight,
                            child: AppButton(
                              label: 'Mark as replied',
                              icon: Icons.reply_outlined,
                              onPressed: () async {
                                try {
                                  await _enquiryService.markReplied(enquiry.id);
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Marked as replied'),
                                        backgroundColor: AppColors.success,
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Failed: $e'),
                                        backgroundColor: AppColors.error,
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
