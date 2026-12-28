import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ARB keys and placeholders match and translations are nonempty', () {
    Map<String, dynamic> read(String locale) => jsonDecode(
      File('lib/l10n/app_$locale.arb').readAsStringSync(),
    ) as Map<String, dynamic>;

    final en = read('en');
    final kn = read('kn');
    final hi = read('hi');
    final keys = en.keys.where((key) => !key.startsWith('@')).toSet();

    for (final translations in [kn, hi]) {
      expect(
        translations.keys.where((key) => !key.startsWith('@')).toSet(),
        keys,
      );
      for (final key in keys) {
        final value = translations[key];
        expect(value, isA<String>(), reason: key);
        expect((value as String).trim(), isNotEmpty, reason: key);
        final englishPlaceholders = RegExp(r'\{(\w+)\}')
            .allMatches(en[key] as String)
            .map((match) => match.group(1))
            .toSet();
        final localizedPlaceholders = RegExp(r'\{(\w+)\}')
            .allMatches(value)
            .map((match) => match.group(1))
            .toSet();
        expect(localizedPlaceholders, englishPlaceholders, reason: key);
      }
    }
  });
}
