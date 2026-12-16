import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/core/session/session_controller.dart';
import 'package:shopshot/models/user_profile.dart';

void main() {
  group('SessionController', () {
    test('clears on sign-out', () {
      final controller = SessionController.forTesting(
        userId: 'test-user',
        role: 'vendor',
        profile: UserProfile(
          id: 'test-user',
          fullName: 'Test User',
          email: 'test@example.com',
          phone: '+1234567890',
          role: UserRole.vendor,
          createdAt: DateTime.now(),
        ),
        isLoading: false,
      );

      expect(controller.isAuthenticated, isTrue);
      expect(controller.userId, equals('test-user'));
      expect(controller.role, equals('vendor'));
      expect(controller.profile, isNotNull);

      controller.clear();

      expect(controller.isAuthenticated, isFalse);
      expect(controller.userId, isNull);
      expect(controller.role, isNull);
      expect(controller.profile, isNull);
    });

    test('isVendor returns true for vendor role', () {
      final controller = SessionController.forTesting(
        userId: 'test-user',
        role: 'vendor',
        profile: UserProfile(
          id: 'test-user',
          fullName: 'Test User',
          email: 'test@example.com',
          phone: '+1234567890',
          role: UserRole.vendor,
          createdAt: DateTime.now(),
        ),
        isLoading: false,
      );

      expect(controller.isVendor, isTrue);
      expect(controller.isCustomer, isFalse);
    });

    test('isCustomer returns true for customer role', () {
      final controller = SessionController.forTesting(
        userId: 'test-user',
        role: 'customer',
        profile: UserProfile(
          id: 'test-user',
          fullName: 'Test User',
          email: 'test@example.com',
          phone: '+1234567890',
          role: UserRole.customer,
          createdAt: DateTime.now(),
        ),
        isLoading: false,
      );

      expect(controller.isCustomer, isTrue);
      expect(controller.isVendor, isFalse);
    });

    test('isAuthenticated returns false when userId is null', () {
      final controller = SessionController.forTesting(
        userId: null,
        role: null,
        profile: null,
        isLoading: false,
      );

      expect(controller.isAuthenticated, isFalse);
    });
  });
}