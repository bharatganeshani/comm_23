import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/core/locale/locale_controller.dart';

void main() {
  test('next cycles English, Kannada, Hindi, English', () {
    final controller = LocaleController();
    expect(controller.languageCode, 'en');
    controller.next();
    expect(controller.languageCode, 'kn');
    controller.next();
    expect(controller.languageCode, 'hi');
    controller.next();
    expect(controller.languageCode, 'en');
  });

  test('setLanguage rejects unknown codes and notifies only on change', () {
    final controller = LocaleController();
    var notifications = 0;
    controller.addListener(() => notifications++);

    expect(controller.setLanguage('xx'), isFalse);
    expect(controller.setLanguage('en'), isFalse);
    expect(notifications, 0);
    expect(controller.setLanguage('kn'), isTrue);
    expect(notifications, 1);
    expect(controller.setLanguage('kn'), isFalse);
    expect(notifications, 1);
  });
}
