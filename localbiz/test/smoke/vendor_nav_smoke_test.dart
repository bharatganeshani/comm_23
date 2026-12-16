import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shopshot/core/session/session_controller.dart';
import 'package:shopshot/core/theme/theme_controller.dart';
import 'package:shopshot/features/vendor/screens/vendor_dashboard_screen.dart';
import 'package:shopshot/models/user_profile.dart';

class _StubThemeController extends ThemeController {
  ThemeMode _mode = ThemeMode.light;
  @override
  ThemeMode get mode => _mode;
  @override
  bool get initialized => true;
  @override
  Future<void> setMode(ThemeMode mode) async {
    _mode = mode;
    notifyListeners();
  }
}

class _FakeSessionController extends SessionController {
  _FakeSessionController() : super.forTesting(
    userId: 'test-vendor',
    role: 'vendor',
    profile: UserProfile(id: 'test-vendor', fullName: 'Test Vendor', email: 'vendor@test.com', phone: '+1234567890', role: UserRole.vendor, createdAt: DateTime.now()),
    isLoading: false,
  );
}

void main() {
  testWidgets('Vendor dashboard navigation bar has all five tabs', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(value: _StubThemeController()..setMode(ThemeMode.light)),
          ChangeNotifierProvider<SessionController>.value(value: _FakeSessionController()),
        ],
        child: MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.light,
          home: const VendorDashboardScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Check that all five navigation labels are present
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('Offers'), findsOneWidget);
    expect(find.text('Enquiries'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    // Profile should not be in the nav bar
    expect(find.text('Profile'), findsNothing);
  });

  testWidgets('Vendor dashboard navigation bar has all five tabs in dark mode', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(value: _StubThemeController()..setMode(ThemeMode.dark)),
          ChangeNotifierProvider<SessionController>.value(value: _FakeSessionController()),
        ],
        child: MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.dark,
          home: const VendorDashboardScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Check that all five navigation labels are present
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('Offers'), findsOneWidget);
    expect(find.text('Enquiries'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    expect(find.text('Profile'), findsNothing);
  });
}