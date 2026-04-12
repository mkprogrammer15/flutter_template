// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get hello => 'Привет';

  @override
  String get goodbye => 'Пока';

  @override
  String get welcome => 'Добро пожаловать';

  @override
  String get appTitle => 'Клир Зон';

  @override
  String get playVsAi => 'Играть против ИИ';

  @override
  String get twoPlayersOneDevice => '2 игрока 1 устройство';

  @override
  String get twoPlayersOnline => '2 игрока онлайн';

  @override
  String get settings => 'Настройки';
}
