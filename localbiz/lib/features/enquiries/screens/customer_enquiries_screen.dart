import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../l10n/app_localizations.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/enquiries/screens/enquiry_thread_screen.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/widgets/enquiry_inbox_card.dart';
import '../../../features/shops/screens/search_screen.dart';
import '../../../models/enquiry_model.dart';

enum _CustomerEnquiryFilter { all, waiting, replied }

class CustomerEnquiriesScreen extends StatefulWidget {
  const CustomerEnquiriesScreen({super.key});

  @override
  State<CustomerEnquiriesScreen> createState() =>
      _CustomerEnquiriesScreenState();
}

class _CustomerEnquiriesScreenState extends State<CustomerEnquiriesScreen> {
  final EnquiryService _enquiryService = EnquiryService();
  _CustomerEnquiryFilter _filter = _CustomerEnquiryFilter.all;

  Future<void> _startNewEnquiry() =>
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const SearchScreen()));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = context.read<AuthProvider>().profile;
    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.enquiriesMyTitle)),
        body: Center(child: Text(l10n.enquiriesPleaseSignIn)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.enquiriesMyTitle,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontFamily: 'Fraunces', fontWeight: FontWeight.w600),
        ),
        actions: [
          FilledButton.tonalIcon(
            onPressed: _startNewEnquiry,
            icon: const Icon(Icons.add_comment_outlined, size: 18),
            label: Text(l10n.enquiriesNew),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: StreamBuilder<List<EnquiryModel>>(
        stream: _enquiryService.enquiriesForCustomer(profile.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError && !snapshot.hasData) {
            return EnquiryInboxPlaceholder(
              icon: Icons.cloud_off_outlined,
              title: l10n.enquiriesCouldNotLoad,
              message: l10n.commonOperationFailed,
              actionIcon: Icons.refresh,
              actionLabel: l10n.enquiriesTryAgain,
              onAction: () => setState(() {}),
            );
          }

          final enquiries = snapshot.data ?? const <EnquiryModel>[];
          final waiting = enquiries
              .where((e) => e.status != EnquiryStatus.replied)
              .toList();
          final replied = enquiries
              .where((e) => e.status == EnquiryStatus.replied)
              .toList();
          final visible = switch (_filter) {
            _CustomerEnquiryFilter.all => enquiries,
            _CustomerEnquiryFilter.waiting => waiting,
            _CustomerEnquiryFilter.replied => replied,
          };

          return RefreshIndicator(
            onRefresh: () async => setState(() {}),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                _InboxHeading(
                  title: l10n.enquiriesYourConversations,
                  subtitle: enquiries.isEmpty
                      ? l10n.enquiriesCustomerEmptySubtitle
                      : l10n.enquiriesCustomerCount(
                          AppFormatters.formatNumber(enquiries.length),
                        ),
                ),
                const SizedBox(height: 16),
                _FilterRow(
                  filter: _filter,
                  allCount: enquiries.length,
                  waitingCount: waiting.length,
                  repliedCount: replied.length,
                  onSelected: (value) => setState(() => _filter = value),
                ),
                const SizedBox(height: 16),
                if (enquiries.isEmpty)
                  EnquiryInboxPlaceholder(
                    icon: Icons.chat_bubble_outline,
                    title: l10n.enquiriesNoneYet,
                    message: l10n.enquiriesStartConversation,
                    actionLabel: l10n.enquiriesFindShop,
                    onAction: _startNewEnquiry,
                  )
                else if (visible.isEmpty)
                  EnquiryInboxPlaceholder(
                    icon: Icons.mark_chat_read_outlined,
                    title: l10n.enquiriesNothingFiltered,
                    message: l10n.enquiriesChooseFilter,
                  )
                else
                  ...visible.map(
                    (enquiry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: EnquiryInboxCard(
                        enquiry: enquiry,
                        isVendor: false,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => EnquiryThreadScreen(
                              enquiry: enquiry,
                              isVendor: false,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InboxHeading extends StatelessWidget {
  const _InboxHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: tt.headlineSmall?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: tt.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.filter,
    required this.allCount,
    required this.waitingCount,
    required this.repliedCount,
    required this.onSelected,
  });

  final _CustomerEnquiryFilter filter;
  final int allCount;
  final int waitingCount;
  final int repliedCount;
  final ValueChanged<_CustomerEnquiryFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip(context, l10n.enquiriesAll, allCount, _CustomerEnquiryFilter.all),
          const SizedBox(width: 8),
          _chip(
            context,
            l10n.enquiriesWaiting,
            waitingCount,
            _CustomerEnquiryFilter.waiting,
          ),
          const SizedBox(width: 8),
          _chip(
            context,
            l10n.enquiriesReplied,
            repliedCount,
            _CustomerEnquiryFilter.replied,
          ),
        ],
      ),
    );
  }

  Widget _chip(
    BuildContext context,
    String label,
    int count,
    _CustomerEnquiryFilter value,
  ) {
    return ChoiceChip(
      label: Text('$label  ${AppFormatters.formatNumber(count)}'),
      selected: filter == value,
      onSelected: (_) => onSelected(value),
    );
  }
}
