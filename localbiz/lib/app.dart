import 'dart:async';

import 'package:flutter_localizations/flutter_localizations.dart' as flutter_localizations;
import 'package:material_ui/material_ui.dart'
    hide GlobalMaterialLocalizations;
import 'package:provider/provider.dart';

import 'core/locale/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/services/auth_provider.dart';
import 'features/customer/screens/customer_home_screen.dart';
import 'features/vendor/screens/vendor_dashboard_screen.dart';
import 'l10n/app_localizations.dart';
import 'l10n/app_localizations_hi.dart';
import 'models/user_profile.dart';

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.contains(locale);

  @override
  Future<AppLocalizations> load(Locale locale) {
    if (locale.languageCode == 'hi' && locale.scriptCode == 'Latn') {
      return Future.value(AppLocalizationsHiLatn());
    }
    return AppLocalizations.delegate.load(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LocaleController()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: Consumer2<LocaleController, ThemeController>(
        builder: (context, localeController, themeController, _) {
          return MaterialApp(
            title: 'LocalBiz',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: const [
              Locale('en'),
              Locale('kn'),
              Locale('hi'),
            ],
            localeResolutionCallback: (locale, supportedLocales) {
              if (locale == null) return supportedLocales.first;
              if (locale.languageCode == 'hi' && locale.scriptCode == 'Latn') {
                return const Locale('hi');
              }
              for (final supported in supportedLocales) {
                if (supported.languageCode == locale.languageCode &&
                    supported.scriptCode == locale.scriptCode) {
                  return supported;
                }
                if (supported.languageCode == locale.languageCode) {
                  return supported;
                }
              }
              return supportedLocales.first;
            },
            localizationsDelegates: [
              _AppLocalizationsDelegate(),
              flutter_localizations.GlobalMaterialLocalizations.delegate,
              flutter_localizations.GlobalWidgetsLocalizations.delegate,
              flutter_localizations.GlobalCupertinoLocalizations.delegate,
            ],
            home: const _AuthGate(),
          );
        },
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    switch (auth.status) {
      case AuthStatus.initializing:
        return const Scaffold(
          backgroundColor: AppColors.surface,
          body: Center(child: CircularProgressIndicator()),
        );
      case AuthStatus.unauthenticated:
        return const LoginScreen();
      case AuthStatus.authenticated:
        final profile = auth.profile;
        if (profile == null) {
          return const LoginScreen();
        }
        if (profile.role == UserRole.vendor) {
          return VendorDashboardScreen(profile: profile);
        }
        return CustomerHomeScreen(profile: profile);
    }
  }
}
