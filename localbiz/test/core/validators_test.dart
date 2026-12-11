import 'package:test/test.dart';
import 'package:localbiz/core/utils/validators.dart';

void main() {
  group('AppValidators', () {
    group('requiredField', () {
      test('returns error for null', () {
        expect(
          AppValidators.requiredField(null, 'Name'),
          equals('Name is required'),
        );
      });

      test('returns error for empty string', () {
        expect(
          AppValidators.requiredField('', 'Name'),
          equals('Name is required'),
        );
      });

      test('returns error for whitespace only', () {
        expect(
          AppValidators.requiredField('   ', 'Name'),
          equals('Name is required'),
        );
      });

      test('returns null for valid input', () {
        expect(AppValidators.requiredField('John', 'Name'), isNull);
      });
    });

    group('email', () {
      test('returns error for null', () {
        expect(AppValidators.email(null), equals('Email is required'));
      });

      test('returns error for empty string', () {
        expect(AppValidators.email(''), equals('Email is required'));
      });

      test('returns error for invalid format (no @)', () {
        expect(
          AppValidators.email('invalid'),
          equals('Enter a valid email address'),
        );
      });

      test('returns error for invalid format (no domain)', () {
        expect(
          AppValidators.email('user@'),
          equals('Enter a valid email address'),
        );
      });

      test('returns error for invalid format (no TLD)', () {
        expect(
          AppValidators.email('user@domain'),
          equals('Enter a valid email address'),
        );
      });

      test('returns null for valid email', () {
        expect(AppValidators.email('user@example.com'), isNull);
        expect(AppValidators.email('user.name@domain.co.in'), isNull);
        expect(AppValidators.email('user+tag@example.org'), isNull);
      });
    });

    group('password', () {
      test('returns error for null', () {
        expect(AppValidators.password(null), equals('Password is required'));
      });

      test('returns error for empty string', () {
        expect(AppValidators.password(''), equals('Password is required'));
      });

      test('returns error for less than 6 characters', () {
        expect(
          AppValidators.password('12345'),
          equals('Password must be at least 6 characters'),
        );
      });

      test('returns null for exactly 6 characters', () {
        expect(AppValidators.password('123456'), isNull);
      });

      test('returns null for more than 6 characters', () {
        expect(AppValidators.password('1234567'), isNull);
        expect(AppValidators.password('verylongpassword'), isNull);
      });
    });

    group('phone', () {
      test('returns error for null', () {
        expect(AppValidators.phone(null), equals('Phone number is required'));
      });

      test('returns error for empty string', () {
        expect(AppValidators.phone(''), equals('Phone number is required'));
      });

      test('returns error for less than 8 digits', () {
        expect(
          AppValidators.phone('1234567'),
          equals('Enter a valid phone number'),
        );
      });

      test('returns null for exactly 10 digits', () {
        expect(AppValidators.phone('9876543210'), isNull);
        expect(AppValidators.phone('+91 98765 43210'), isNull);
        expect(AppValidators.phone('98765-43210'), isNull);
      });

      test('returns null for valid phone with country code', () {
        expect(AppValidators.phone('+1 555 123 4567'), isNull);
      });

      test('returns error for more than 15 digits', () {
        expect(
          AppValidators.phone('1234567890123456'),
          equals('Enter a valid phone number'),
        );
      });
    });

    group('price', () {
      test('returns error for null', () {
        expect(AppValidators.price(null), equals('Price is required'));
      });

      test('returns error for empty string', () {
        expect(AppValidators.price(''), equals('Price is required'));
      });

      test('returns error for zero', () {
        expect(
          AppValidators.price('0'),
          equals('Enter a valid positive price'),
        );
      });

      test('returns error for negative', () {
        expect(
          AppValidators.price('-10'),
          equals('Enter a valid positive price'),
        );
      });

      test('returns error for non-numeric', () {
        expect(
          AppValidators.price('abc'),
          equals('Enter a valid positive price'),
        );
      });

      test('returns null for positive integer', () {
        expect(AppValidators.price('100'), isNull);
        expect(AppValidators.price('1'), isNull);
      });

      test('returns null for positive decimal', () {
        expect(AppValidators.price('99.99'), isNull);
        expect(AppValidators.price('0.01'), isNull);
      });
    });

    group('confirmPassword', () {
      test('returns error for null', () {
        expect(
          AppValidators.confirmPassword(null, 'password'),
          equals('Please confirm your password'),
        );
      });

      test('returns error for empty', () {
        expect(
          AppValidators.confirmPassword('', 'password'),
          equals('Please confirm your password'),
        );
      });

      test('returns error for mismatch', () {
        expect(
          AppValidators.confirmPassword('different', 'password'),
          equals('Passwords do not match'),
        );
      });

      test('returns null for match', () {
        expect(AppValidators.confirmPassword('password', 'password'), isNull);
      });
    });
  });
}
