// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get hello => 'Hallo';

  @override
  String get goodbye => 'Tschüss';

  @override
  String get welcome => 'Willkommen';

  @override
  String get appTitle => 'Clear Zone';

  @override
  String get playVsAi => 'Spiele gegen KI';

  @override
  String get twoPlayersOneDevice => '2 Spieler 1 Gerät';

  @override
  String get twoPlayersOnline => '2 Spieler Online';

  @override
  String get settings => 'Einstellungen';
}
