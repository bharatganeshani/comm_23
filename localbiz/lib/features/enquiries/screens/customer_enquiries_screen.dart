import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/constants/app_constants.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/screens/enquiry_thread_screen.dart';
import '../../../models/enquiry_model.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/loading_view.dart';

class CustomerEnquiriesScreen extends StatefulWidget {
  const CustomerEnquiriesScreen({super.key});

  @override
  State<CustomerEnquiriesScreen> createState() => _CustomerEnquiriesScreenState();
}

class _CustomerEnquiriesScreenState extends State<CustomerEnquiriesScreen> {
  final EnquiryService _enquiryService = EnquiryService();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final profile = authProvider.profile;

    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('My Enquiries')),
        body: const Center(child: Text('Please sign in')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Enquiries',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Fraunces',
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}),
        child: StreamBuilder<List<EnquiryModel>>(
          stream: _enquiryService.enquiriesForCustomer(profile.id),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const LoadingView();
            }
            if (snapshot.hasError) {
              return EmptyStateCard(
                title: 'Error loading enquiries',
                subtitle: snapshot.error.toString(),
              );
            }
            final enquiries = snapshot.data ?? [];
            if (enquiries.isEmpty) {
              return const EmptyStateCard(
                title: 'No enquiries yet',
                subtitle: 'Your sent enquiries will appear here.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: enquiries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final enquiry = enquiries[i];
                final isReplied = enquiry.status == EnquiryStatus.replied;
                return InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => EnquiryThreadScreen(
                        enquiry: enquiry,
                        isVendor: false,
                      ),
                    ),
                  ),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context).dividerTheme.color ?? Colors.transparent,
                      ),
                    ),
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
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontFamily: 'Fraunces',
                                          fontWeight: FontWeight.w600,
                                          color: Theme.of(context).textTheme.titleMedium?.color,
                                        ),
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
                                  border: Border.all(
                                    color: isReplied
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).dividerTheme.color ?? Colors.transparent,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isReplied ? 'Replied' : 'Open',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'InstrumentSans',
                                    color: isReplied
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).textTheme.bodySmall?.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (enquiry.productName != null) ...[
                            Text(
                              'Product: ${enquiry.productName}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).textTheme.bodySmall?.color,
                                    fontFamily: 'InstrumentSans',
                                  ),
                            ),
                            const SizedBox(height: 4),
                          ],
                          Text(
                            enquiry.message,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                  fontFamily: 'InstrumentSans',
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppFormatters.formatDate(enquiry.createdAt),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).textTheme.bodySmall?.color,
                                  fontFamily: 'InstrumentSans',
                                ),
                          ),
                        ],
                      ),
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