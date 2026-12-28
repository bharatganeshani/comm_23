import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'core/session/session_controller.dart';
import 'core/locale/locale_controller.dart';
import 'l10n/app_localizations.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/services/auth_provider.dart';
import 'features/customer/screens/map_screen.dart';
import 'features/vendor/screens/vendor_dashboard_screen.dart';
import 'models/user_profile.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
        ChangeNotifierProvider<ThemeController>(create: (_) => ThemeController()),
        ChangeNotifierProvider<LocaleController>(create: (_) => LocaleController()),
        ChangeNotifierProvider<SessionController>(create: (_) => SessionController()..initialize()),
      ],
      child: const _AppBuilder(),
    );
  }
}

class _AppBuilder extends StatefulWidget {
  const _AppBuilder();

  @override
  State<_AppBuilder> createState() => _AppBuilderState();
}

class _AppBuilderState extends State<_AppBuilder> {
  late final ThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _themeController = context.read<ThemeController>();
    _themeController.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final localeController = context.watch<LocaleController>();
    Intl.defaultLocale = localeController.languageCode;
    return Consumer<ThemeController>(
      builder: (context, themeController, _) {
        return MaterialApp(
          title: 'Shopspot',
          debugShowCheckedModeBanner: false,
          locale: localeController.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: _localizedTextTheme(AppTheme.light, localeController.languageCode),
          darkTheme: _localizedTextTheme(AppTheme.dark, localeController.languageCode),
          themeMode: themeController.mode,
          home: themeController.initialized
              ? const _AuthGate()
              : const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
        );
      },
    );
  }

  ThemeData _localizedTextTheme(ThemeData theme, String languageCode) {
    if (languageCode == 'en') return theme;
    return theme.copyWith(
      textTheme: theme.textTheme.copyWith(
        bodyLarge: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
        bodyMedium: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
        bodySmall: theme.textTheme.bodySmall?.copyWith(height: 1.5),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final session = context.watch<SessionController>();

    if (auth.status == AuthStatus.initializing) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      );
    }

    if (auth.status == AuthStatus.unauthenticated) {
      return const LoginScreen();
    }

    final profile = auth.profile;
    if (profile == null) {
      return const LoginScreen();
    }

    if (session.profile?.id != profile.id ||
        session.role != profile.role.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        session.updateProfile(profile);
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (profile.role == UserRole.vendor) {
      return const VendorDashboardScreen();
    }
    return const MapScreen();
  }
}
