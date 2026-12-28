import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/locale/locale_controller.dart';
import '../l10n/app_localizations.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LocaleController>().languageCode;
    final l10n = AppLocalizations.of(context);
    final name = switch (language) {
      'kn' => l10n.languageNameKn,
      'hi' => l10n.languageNameHi,
      _ => l10n.languageNameEn,
    };
    return Tooltip(
      message: l10n.languageButtonTooltip,
      child: OutlinedButton(
        onPressed: context.read<LocaleController>().next,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 36),
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
