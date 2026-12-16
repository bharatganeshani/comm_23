import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shopshot/core/session/session_controller.dart';
import 'package:shopshot/core/theme/theme_controller.dart';
import 'package:shopshot/features/customer/screens/map_screen.dart';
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
    userId: 'test-customer',
    role: 'customer',
    profile: UserProfile(id: 'test-customer', fullName: 'Test Customer', email: 'test@test.com', phone: '+1234567890', role: UserRole.customer, createdAt: DateTime.now()),
    isLoading: false,
  );
}

void main() {
  testWidgets('Customer home opens MapScreen with light theme', (tester) async {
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
          home: const MapScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Map'), findsOneWidget);
    expect(find.text('List'), findsOneWidget);
    expect(find.text('Enquiries'), findsOneWidget);
    expect(find.text('Hello,'), findsNothing);
  });

  testWidgets('Customer home opens MapScreen with dark theme', (tester) async {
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
          home: const MapScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Map'), findsOneWidget);
    expect(find.text('List'), findsOneWidget);
    expect(find.text('Enquiries'), findsOneWidget);
    expect(find.text('Hello,'), findsNothing);
  });
}