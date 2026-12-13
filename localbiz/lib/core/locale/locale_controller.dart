import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class LocaleController extends ChangeNotifier {
  Locale _locale = const Locale('en');

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('kn'),
    Locale('hi'),
    Locale.fromSubtags(languageCode: 'hi', scriptCode: 'Latn'),
  ];

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (supportedLocales.contains(locale) && _locale != locale) {
      _locale = locale;
      notifyListeners();
    }
  }

  String getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'kn':
        return 'ಕನ್ನಡ';
      case 'hi':
        if (locale.scriptCode == 'Latn') {
          return 'Hinglish';
        }
        return 'हिन्दी';
      default:
        return 'English';
    }
  }
}