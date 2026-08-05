import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class AppLocalizations {
  AppLocalizations(this.locale);
  final Locale locale;
  late final Map<String, dynamic> _strings;
  static const supportedLocales = [Locale('en'), Locale('fa'), Locale('ar'), Locale('de'), Locale('fr'), Locale('es'), Locale('tr')];
  static bool isRtl(Locale locale) => ['fa', 'ar'].contains(locale.languageCode);
  static AppLocalizations of(BuildContext context) => Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  Future<void> load() async => _strings = json.decode(await rootBundle.loadString('assets/i18n/${locale.languageCode}.json'));
  String t(String key) => _strings[key] as String? ?? key;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();
  @override bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);
  @override Future<AppLocalizations> load(Locale locale) async { final l = AppLocalizations(locale); await l.load(); return l; }
  @override bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
