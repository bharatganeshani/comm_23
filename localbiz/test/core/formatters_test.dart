import 'package:test/test.dart';
import 'package:localbiz/core/utils/formatters.dart';

void main() {
  group('AppFormatters', () {
    group('formatPrice', () {
      test('formats zero price', () {
        expect(AppFormatters.formatPrice(0), equals('₹ 0'));
      });

      test('formats integer price without decimals', () {
        expect(AppFormatters.formatPrice(100), equals('₹ 100'));
        expect(AppFormatters.formatPrice(1000), equals('₹ 1,000'));
        expect(AppFormatters.formatPrice(100000), equals('₹ 1,00,000'));
      });

      test('formats decimal price with two decimals', () {
        expect(AppFormatters.formatPrice(99.99), equals('₹ 99.99'));
        expect(AppFormatters.formatPrice(100.50), equals('₹ 100.50'));
        expect(AppFormatters.formatPrice(0.99), equals('₹ 0.99'));
      });

      test('formats large numbers with Indian numbering', () {
        expect(AppFormatters.formatPrice(10000000), equals('₹ 1,00,00,000'));
      });

      test('handles double that is actually an integer', () {
        expect(AppFormatters.formatPrice(100.0), equals('₹ 100'));
        expect(AppFormatters.formatPrice(100.00), equals('₹ 100'));
      });
    });

    group('formatDate', () {
      test('formats date correctly', () {
        final date = DateTime(2024, 1, 15);
        expect(AppFormatters.formatDate(date), equals('15 Jan 2024'));
      });

      test('formats different months', () {
        expect(
          AppFormatters.formatDate(DateTime(2024, 2, 1)),
          equals('01 Feb 2024'),
        );
        expect(
          AppFormatters.formatDate(DateTime(2024, 12, 31)),
          equals('31 Dec 2024'),
        );
      });
    });

    group('toIsoDate', () {
      test('formats date as yyyy-MM-dd', () {
        final date = DateTime(2024, 1, 5);
        expect(AppFormatters.toIsoDate(date), equals('2024-01-05'));
      });

      test('pads single digit month and day', () {
        expect(
          AppFormatters.toIsoDate(DateTime(2024, 12, 9)),
          equals('2024-12-09'),
        );
      });
    });
  });
}
