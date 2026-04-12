// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get hello => 'Hello';

  @override
  String get goodbye => 'Tschüss';

  @override
  String get welcome => 'Willkommen';

  @override
  String get appTitle => 'Clear Zone';

  @override
  String get playVsAi => 'Play vs AI';

  @override
  String get twoPlayersOneDevice => '2 Players 1 Device';

  @override
  String get twoPlayersOnline => '2 Players Online';

  @override
  String get settings => 'Settings';
}
