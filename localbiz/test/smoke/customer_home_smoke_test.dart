import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:localbiz/core/theme/theme_controller.dart';
import 'package:localbiz/features/customer/screens/map_screen.dart';
import 'package:localbiz/models/user_profile.dart';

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

class _FakeUserProfile extends UserProfile {
  _FakeUserProfile() : super(id: 'test-customer', email: 'test@test.com', fullName: 'Test Customer', phone: '+1234567890', role: UserRole.customer, createdAt: DateTime.now());
}

void main() {
  testWidgets('Customer home opens MapScreen with light theme', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(value: _StubThemeController()..setMode(ThemeMode.light)),
        ],
        child: MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.light,
          home: MapScreen(profile: _FakeUserProfile()),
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
        ],
        child: MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.dark,
          home: MapScreen(profile: _FakeUserProfile()),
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