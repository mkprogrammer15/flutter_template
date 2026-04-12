import 'package:clear_zone/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

mixin LocalizationService {
  Locale? setLocaleFromDeviceLanguage(Locale? deviceLocale) {
    switch (deviceLocale?.languageCode ?? 'en') {
      case 'en':
        return const Locale('en', 'US');
      case 'de':
        return const Locale('de', 'DE');
      case 'ru':
        return const Locale('ru', 'RU');
      case 'ua':
        return const Locale('ua', 'UA');
      case 'fr':
        return const Locale('fr', 'FR');
      case 'it':
        return const Locale('it', 'IT');
      case 'tr':
        return const Locale('tr', 'TR');
      case 'es':
        return const Locale('es', 'ES');
      default:
        return const Locale('en', 'US');
    }
  }
}

extension Localizations on BuildContext {
  AppLocalizations get localization => AppLocalizations.of(this)!;
}

extension StringExtensions on String {
  /// Capitalize the first letter of the string.
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Capitalize the first letter of each word in the string.
  String capitalizeWords() => split(' ')
      .map(
        (word) => word.isNotEmpty ? word[0].toUpperCase() + word.substring(1).toLowerCase() : word,
      )
      .join(' ');
}
