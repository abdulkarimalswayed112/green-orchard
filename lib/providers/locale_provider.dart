import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A null preference follows the device language until the user chooses one.
class LocaleProvider extends ChangeNotifier {
  LocaleProvider(this._preferences) {
    final saved = _preferences.getString('language_code');
    if (saved == 'ar' || saved == 'en') _locale = Locale(saved!);
  }

  final SharedPreferences _preferences;
  Locale? _locale;
  Locale? get locale => _locale;

  Future<void> setLanguage(String code) async {
    if (code != 'ar' && code != 'en') return;
    await _preferences.setString('language_code', code);
    _locale = Locale(code);
    notifyListeners();
  }
}
