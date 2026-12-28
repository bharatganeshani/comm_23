import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/locale/locale_controller.dart';
import '../../features/auth/services/auth_provider.dart';
import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.profile});

  final UserProfile profile;

  Future<void> _confirmSignOut(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Icon(Icons.logout_rounded, color: cs.error),
        title: Text(l10n.profileSignOutPrompt),
        content: Text(l10n.profileConfirmSignOut),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              foregroundColor: cs.error,
              backgroundColor: cs.error.withOpacity(0.10),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.profileSignOut),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<AuthProvider>().signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isBusy = context.watch<AuthProvider>().isBusy;
    final name = profile.fullName.trim().isNotEmpty
        ? profile.fullName.trim()
        : l10n.profileDefaultName;
    final nameParts = name.split(RegExp(r'\s+'));
    final initials = nameParts
        .take(2)
        .map((part) => part.characters.first.toUpperCase())
        .join();
    final isVendor = profile.role == UserRole.vendor;
    final roleDescription = isVendor
        ? l10n.profileVendorDescription
        : l10n.profileCustomerDescription;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
      children: [
        Text(
          l10n.profileYourProfile,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.profileAccountPreferences,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
            fontFamily: 'InstrumentSans',
          ),
        ),
        const SizedBox(height: 22),
        _ProfileHero(
          name: name,
          email: profile.email,
          initials: initials,
          role: profile.role,
        ),
        const SizedBox(height: 24),
        _SectionHeading(
          title: l10n.profileContactDetails,
          subtitle: l10n.profileInformationLinked,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              children: [
                _ProfileDetail(
                  icon: Icons.mail_outline_rounded,
                  label: l10n.profileEmailAddress,
                  value: profile.email.isNotEmpty
                      ? profile.email
                      : l10n.profileNotProvided,
                ),
                Divider(color: cs.outline.withOpacity(0.45)),
                _ProfileDetail(
                  icon: Icons.phone_outlined,
                  label: l10n.profilePhoneNumber,
                  value: profile.phone.isNotEmpty
                      ? profile.phone
                      : l10n.profileNotProvided,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        _SectionHeading(title: l10n.profileLanguage, subtitle: ''),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Consumer<LocaleController>(
              builder: (context, locale, _) => SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'en', label: Text(l10n.languageNameEn)),
                  ButtonSegment(value: 'kn', label: Text(l10n.languageNameKn)),
                  ButtonSegment(value: 'hi', label: Text(l10n.languageNameHi)),
                ],
                selected: {locale.languageCode},
                onSelectionChanged: (codes) => locale.setLanguage(codes.first),
                showSelectedIcon: false,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        _SectionHeading(title: l10n.profileAccountType, subtitle: roleDescription),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _IconBadge(
                  icon: isVendor
                      ? Icons.storefront_rounded
                      : Icons.shopping_bag_outlined,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.profileAccountLabel(
                          profile.role == UserRole.vendor
                              ? l10n.authVendor
                              : l10n.authCustomer,
                        ),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                      if (profile.createdAt != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          l10n.profileMemberSince(
                            MaterialLocalizations.of(context).formatMediumDate(
                              profile.createdAt!.toLocal(),
                            ),
                          ),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        Divider(color: cs.outline.withOpacity(0.45)),
        const SizedBox(height: 18),
        Text(
          l10n.profileSession,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.profileSignOutDevice,
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton(
          onPressed: isBusy ? null : () => _confirmSignOut(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: cs.error,
            side: BorderSide(color: cs.error.withOpacity(0.45)),
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: isBusy
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: cs.error,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, size: 18),
                    SizedBox(width: 9),
                    Text(l10n.profileSignOut),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero({
    required this.name,
    required this.email,
    required this.initials,
    required this.role,
  });

  final String name;
  final String email;
  final String initials;
  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isVendor = role == UserRole.vendor;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.primary, cs.secondary],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withOpacity(0.18),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 68,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cs.onPrimary.withOpacity(0.14),
              border: Border.all(color: cs.onPrimary.withOpacity(0.32)),
            ),
            child: Text(
              initials,
              style: TextStyle(
                color: cs.onPrimary,
                fontSize: 23,
                fontWeight: FontWeight.w700,
                fontFamily: 'Fraunces',
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: cs.onPrimary,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Fraunces',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email.isNotEmpty
                      ? email
                      : l10n.profileEmailMissing,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: cs.onPrimary.withOpacity(0.82),
                    fontSize: 13,
                    fontFamily: 'InstrumentSans',
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: cs.onPrimary.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: cs.onPrimary.withOpacity(0.22)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isVendor
                            ? Icons.storefront_rounded
                            : Icons.shopping_bag_outlined,
                        size: 14,
                        color: cs.onPrimary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        l10n.profileAccountLabel(
                          role == UserRole.vendor
                              ? l10n.authVendor
                              : l10n.authCustomer,
                        ),
                        style: TextStyle(
                          color: cs.onPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          _IconBadge(icon: icon),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 42,
      height: 42,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, size: 20, color: cs.primary),
    );
  }
}
