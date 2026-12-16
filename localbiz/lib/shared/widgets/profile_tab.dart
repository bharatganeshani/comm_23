import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/auth/services/auth_provider.dart';
import '../../models/user_profile.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.profile});

  final UserProfile profile;

  Future<void> _confirmSignOut(BuildContext context) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Icon(Icons.logout_rounded, color: cs.error),
        title: const Text('Sign out?'),
        content: const Text(
          'You can sign back in to access your account again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              foregroundColor: cs.error,
              backgroundColor: cs.error.withOpacity(0.10),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sign out'),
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
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isBusy = context.watch<AuthProvider>().isBusy;
    final name = profile.fullName.trim().isNotEmpty
        ? profile.fullName.trim()
        : 'ShopShot User';
    final nameParts = name.split(RegExp(r'\s+'));
    final initials = nameParts
        .take(2)
        .map((part) => part.characters.first.toUpperCase())
        .join();
    final isVendor = profile.role == UserRole.vendor;
    final roleDescription = isVendor
        ? 'Manage your storefront and connect with customers.'
        : 'Discover local shops and keep your enquiries in one place.';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
      children: [
        Text(
          'Your profile',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Your account details and preferences.',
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
          title: 'Contact details',
          subtitle: 'The information linked to your account.',
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              children: [
                _ProfileDetail(
                  icon: Icons.mail_outline_rounded,
                  label: 'Email address',
                  value: profile.email.isNotEmpty
                      ? profile.email
                      : 'Not provided',
                ),
                Divider(color: cs.outline.withOpacity(0.45)),
                _ProfileDetail(
                  icon: Icons.phone_outlined,
                  label: 'Phone number',
                  value: profile.phone.isNotEmpty
                      ? profile.phone
                      : 'Not provided',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        _SectionHeading(title: 'Account type', subtitle: roleDescription),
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
                        '${profile.role.label} account',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                      if (profile.createdAt != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Member since ${MaterialLocalizations.of(context).formatMediumDate(profile.createdAt!.toLocal())}',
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
          'Session',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Sign out of ShopShot on this device.',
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
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, size: 18),
                    SizedBox(width: 9),
                    Text('Sign out'),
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
                  email.isNotEmpty ? email : 'Email not provided',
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
                        '${role.label} account',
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
