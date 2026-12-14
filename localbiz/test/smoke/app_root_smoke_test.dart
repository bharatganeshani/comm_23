import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:localbiz/core/theme/app_theme.dart';
import 'package:localbiz/core/theme/theme_controller.dart';
import 'package:localbiz/features/auth/screens/login_screen.dart';
import 'package:localbiz/features/auth/services/auth_provider.dart';
import 'package:localbiz/features/auth/services/auth_service.dart';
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

class _StubAuthProvider extends ChangeNotifier implements AuthProvider {
  @override
  AuthStatus get status => AuthStatus.unauthenticated;

  @override
  UserProfile? get profile => null;

  @override
  bool get isBusy => false;

  @override
  String? get errorMessage => null;

  @override
  Future<bool> signIn({required String email, required String password}) async {
    return false;
  }

  @override
  Future<void> signOut() async {}

  @override
  void clearError() {}

  @override
  Future<SignUpResult?> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    return null;
  }

  @override
  Future<bool> sendPasswordReset(String email) async {
    return false;
  }
}

void main() {
  testWidgets('App root pumps LoginScreen inside MaterialApp with light theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(
              value: _StubThemeController()..setMode(ThemeMode.light)),
          ChangeNotifierProvider<AuthProvider>.value(value: _StubAuthProvider()),
        ],
        child: MaterialApp(
          title: 'LocalBiz',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.light,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('App root pumps LoginScreen inside MaterialApp with dark theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(
              value: _StubThemeController()..setMode(ThemeMode.dark)),
          ChangeNotifierProvider<AuthProvider>.value(value: _StubAuthProvider()),
        ],
        child: MaterialApp(
          title: 'LocalBiz',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });

  testWidgets('Password field is obscured', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeController>.value(
              value: _StubThemeController()..setMode(ThemeMode.light)),
          ChangeNotifierProvider<AuthProvider>.value(value: _StubAuthProvider()),
        ],
        child: MaterialApp(
          title: 'LocalBiz',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.light,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final passwordField = find.byWidgetPredicate((widget) =>
        widget is TextField && widget.obscureText == true);
    expect(passwordField, findsOneWidget);
  });
}
