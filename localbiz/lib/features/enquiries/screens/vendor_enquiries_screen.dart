import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../l10n/app_localizations.dart';
import '../../../features/auth/services/auth_provider.dart';
import '../../../features/enquiries/screens/enquiry_thread_screen.dart';
import '../../../features/enquiries/services/enquiry_service.dart';
import '../../../features/enquiries/widgets/enquiry_inbox_card.dart';
import '../../../models/enquiry_model.dart';

enum _VendorEnquiryFilter { all, needsReply, replied }

class VendorEnquiriesScreen extends StatefulWidget {
  const VendorEnquiriesScreen({super.key});

  @override
  State<VendorEnquiriesScreen> createState() => _VendorEnquiriesScreenState();
}

class _VendorEnquiriesScreenState extends State<VendorEnquiriesScreen> {
  final EnquiryService _enquiryService = EnquiryService();
  _VendorEnquiryFilter _filter = _VendorEnquiryFilter.all;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = context.read<AuthProvider>().profile;
    if (profile == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.enquiriesVendorTitle)),
        body: Center(child: Text(l10n.enquiriesPleaseSignIn)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.enquiriesVendorTitle,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontFamily: 'Fraunces', fontWeight: FontWeight.w600),
        ),
      ),
      body: StreamBuilder<List<EnquiryModel>>(
        stream: _enquiryService.enquiriesForVendor(profile.id),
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
          final needsReply = enquiries
              .where((e) => e.status != EnquiryStatus.replied)
              .toList();
          final replied = enquiries
              .where((e) => e.status == EnquiryStatus.replied)
              .toList();
          final visible = switch (_filter) {
            _VendorEnquiryFilter.all => enquiries,
            _VendorEnquiryFilter.needsReply => needsReply,
            _VendorEnquiryFilter.replied => replied,
          };

          return RefreshIndicator(
            onRefresh: () async => setState(() {}),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                _VendorInboxHeading(
                  title: l10n.enquiriesCustomerConversations,
                  subtitle: enquiries.isEmpty
                      ? l10n.enquiriesVendorEmptySubtitle
                      : l10n.enquiriesWaitingForReply(
                          AppFormatters.formatNumber(needsReply.length),
                        ),
                ),
                const SizedBox(height: 16),
                _VendorFilterRow(
                  filter: _filter,
                  allCount: enquiries.length,
                  needsReplyCount: needsReply.length,
                  repliedCount: replied.length,
                  onSelected: (value) => setState(() => _filter = value),
                ),
                const SizedBox(height: 16),
                if (enquiries.isEmpty)
                  EnquiryInboxPlaceholder(
                    icon: Icons.inbox_outlined,
                    title: l10n.enquiriesNoCustomerYet,
                    message: l10n.enquiriesCustomerStart,
                  )
                else if (visible.isEmpty)
                  EnquiryInboxPlaceholder(
                    icon: Icons.forum_outlined,
                    title: l10n.enquiriesNoConversationsFiltered,
                    message: l10n.enquiriesChooseCustomerFilter,
                  )
                else
                  ...visible.map(
                    (enquiry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: EnquiryInboxCard(
                        enquiry: enquiry,
                        isVendor: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => EnquiryThreadScreen(
                              enquiry: enquiry,
                              isVendor: true,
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

class _VendorInboxHeading extends StatelessWidget {
  const _VendorInboxHeading({required this.title, required this.subtitle});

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

class _VendorFilterRow extends StatelessWidget {
  const _VendorFilterRow({
    required this.filter,
    required this.allCount,
    required this.needsReplyCount,
    required this.repliedCount,
    required this.onSelected,
  });

  final _VendorEnquiryFilter filter;
  final int allCount;
  final int needsReplyCount;
  final int repliedCount;
  final ValueChanged<_VendorEnquiryFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip(l10n.enquiriesAll, allCount, _VendorEnquiryFilter.all),
          const SizedBox(width: 8),
          _chip(
            l10n.enquiriesNeedsReply,
            needsReplyCount,
            _VendorEnquiryFilter.needsReply,
          ),
          const SizedBox(width: 8),
          _chip(l10n.enquiriesReplied, repliedCount, _VendorEnquiryFilter.replied),
        ],
      ),
    );
  }

  Widget _chip(String label, int count, _VendorEnquiryFilter value) {
    return ChoiceChip(
      label: Text('$label  ${AppFormatters.formatNumber(count)}'),
      selected: filter == value,
      onSelected: (_) => onSelected(value),
    );
  }
}
