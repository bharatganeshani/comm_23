import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/core/locale/locale_controller.dart';

void main() {
  test('assistant language is restricted to en, kn, or hi', () {
    expect(LocaleController.normalizeCode('en'), 'en');
    expect(LocaleController.normalizeCode('kn'), 'kn');
    expect(LocaleController.normalizeCode('hi'), 'hi');
    expect(LocaleController.normalizeCode(null), 'en');
    expect(LocaleController.normalizeCode('xx'), 'en');
  });
}
