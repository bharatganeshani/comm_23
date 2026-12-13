import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/services/auth_provider.dart';
import 'features/customer/screens/customer_home_screen.dart';
import 'features/vendor/screens/vendor_dashboard_screen.dart';
import 'models/user_profile.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, _) {
          return MaterialApp(
            title: 'LocalBiz',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light as ThemeData?,
            darkTheme: AppTheme.dark as ThemeData?,
            themeMode: themeController.mode as ThemeMode?,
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
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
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