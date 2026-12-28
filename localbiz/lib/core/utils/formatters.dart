import 'package:intl/intl.dart';

class AppFormatters {
  static String formatNumber(num value, {int decimalDigits = 0}) =>
      NumberFormat.decimalPatternDigits(decimalDigits: decimalDigits).format(value);

  static String formatDistance(num distanceKm) =>
      '${NumberFormat.decimalPatternDigits(decimalDigits: 1).format(distanceKm)} km';

  static String formatPrice(num price) {
    final formatter = NumberFormat.currency(
      locale: Intl.defaultLocale == null ? 'en_IN' : '${Intl.defaultLocale}_IN',
      symbol: '₹ ',
      decimalDigits: price.truncateToDouble() == price ? 0 : 2,
    );
    return formatter.format(price);
  }

  static String formatDate(DateTime date) =>
      DateFormat('dd MMM yyyy', Intl.defaultLocale).format(date);

  static String toIsoDate(DateTime date) =>
      DateFormat('yyyy-MM-dd', Intl.defaultLocale).format(date);

  static String formatDateTime(DateTime date) =>
      DateFormat('dd MMM yyyy, HH:mm', Intl.defaultLocale).format(date);
}
