import 'package:flutter/widgets.dart';

class LocaleController extends ChangeNotifier {
  static const List<String> supportedCodes = ['en', 'kn', 'hi'];

  String _languageCode = 'en';

  String get languageCode => _languageCode;
  Locale get locale => Locale(_languageCode);

  static String normalizeCode(String? code) =>
      supportedCodes.contains(code) ? code! : 'en';

  void next() {
    final index = supportedCodes.indexOf(_languageCode);
    setLanguage(supportedCodes[(index + 1) % supportedCodes.length]);
  }

  bool setLanguage(String code) {
    if (!supportedCodes.contains(code) || code == _languageCode) return false;
    _languageCode = code;
    notifyListeners();
    return true;
  }
}
