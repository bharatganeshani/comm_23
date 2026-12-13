import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/theme_controller.dart';
import '../l10n/app_localizations.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, themeController, _) {
        final l10n = AppLocalizations.of(context);

        return PopupMenuButton<ThemeMode>(
          tooltip: l10n.settingsTheme,
          icon: const Icon(Icons.brightness_6_outlined),
          onSelected: (mode) => themeController.setThemeMode(mode),
          itemBuilder: (context) => [
            _buildMenuItem(
              context,
              themeController,
              ThemeMode.light,
              l10n.settingsLightTheme,
            ),
            _buildMenuItem(
              context,
              themeController,
              ThemeMode.dark,
              l10n.settingsDarkTheme,
            ),
            _buildMenuItem(
              context,
              themeController,
              ThemeMode.system,
              l10n.settingsSystemTheme,
            ),
          ],
        );
      },
    );
  }

  PopupMenuEntry<ThemeMode> _buildMenuItem(
    BuildContext context,
    ThemeController themeController,
    ThemeMode mode,
    String label,
  ) {
    final isSelected = themeController.themeMode == mode;
    return PopupMenuItem<ThemeMode>(
      value: mode,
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