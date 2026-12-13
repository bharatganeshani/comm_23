import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/locale/locale_controller.dart';
import '../l10n/app_localizations.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocaleController>(
      builder: (context, localeController, _) {
        final l10n = AppLocalizations.of(context);

        return PopupMenuButton<Locale>(
          tooltip: l10n.settingsLanguage,
          icon: const Icon(Icons.language_outlined),
          onSelected: (locale) => localeController.setLocale(locale),
          itemBuilder: (context) => [
            _buildMenuItem(
              context,
              localeController,
              const Locale('en'),
              'English',
            ),
            _buildMenuItem(
              context,
              localeController,
              const Locale('kn'),
              'ಕನ್ನಡ',
            ),
            _buildMenuItem(
              context,
              localeController,
              const Locale('hi'),
              'हिन्दी',
            ),
            _buildMenuItem(
              context,
              localeController,
              Locale.fromSubtags(languageCode: 'hi', scriptCode: 'Latn'),
              'Hinglish',
            ),
          ],
        );
      },
    );
  }

  PopupMenuEntry<Locale> _buildMenuItem(
    BuildContext context,
    LocaleController localeController,
    Locale locale,
    String label,
  ) {
    final isSelected = localeController.locale == locale;
    return PopupMenuItem<Locale>(
      value: locale,
      child: Row(
        children: [
          if (isSelected) ...[
            const Icon(Icons.check, size: 20),
            const SizedBox(width: 8),
          ] else
            const SizedBox(width: 28),
          Text(label),
        ],
      ),
    );
  }
}