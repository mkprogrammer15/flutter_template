import 'dart:ui';

// ignore: avoid_classes_with_only_static_members
class LocalizationHelpers {
  static List<LocaleInfo> languages = [
    LocaleInfo(locale: const Locale('de', 'DE'), isActive: false),
    LocaleInfo(locale: const Locale('en', 'US'), isActive: false),
    LocaleInfo(locale: const Locale('ru', 'RU'), isActive: false),
  ];
}

class LocaleInfo {
  final Locale locale;
  bool isActive;
  LocaleInfo({
    required this.locale,
    required this.isActive,
  });
}
