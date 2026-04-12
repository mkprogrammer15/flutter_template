import 'package:bloc/bloc.dart';
import 'package:clear_zone/app/shared_blocs/localization_cubit/localization_helpers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'localization_state.dart';

class LocalizationCubit extends Cubit<LocalizationState> {
  LocalizationCubit() : super(LocalizationInitial()) {
    loadLocale();
  }

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('languageCode');
    final countryCode = prefs.getString('countryCode');

    if (languageCode != null) {
      checkActiveLocale(languageCode);
      emit(LocalizationChanged(Locale(languageCode, countryCode), LocalizationHelpers.languages));
    } else {
      final currentLocaleFromDevice = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      checkActiveLocale(currentLocaleFromDevice);
      await setLocale(
        Locale(
          currentLocaleFromDevice,
          WidgetsBinding.instance.platformDispatcher.locale.countryCode,
        ),
      );
    }
  }

  void checkActiveLocale(String languageCode) {
    switch (languageCode) {
      case 'de':
        LocalizationHelpers.languages[0].isActive = true;
        LocalizationHelpers.languages[1].isActive = false;
        LocalizationHelpers.languages[2].isActive = false;
        break;
      case 'en':
        LocalizationHelpers.languages[0].isActive = false;
        LocalizationHelpers.languages[1].isActive = true;
        LocalizationHelpers.languages[2].isActive = false;
        break;
      case 'ru':
        LocalizationHelpers.languages[0].isActive = false;
        LocalizationHelpers.languages[1].isActive = false;
        LocalizationHelpers.languages[2].isActive = true;
        break;
      default:
    }
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', locale.languageCode);
    await prefs.setString('countryCode', locale.countryCode ?? '');
    checkActiveLocale(locale.languageCode);
    emit(LocalizationChanged(locale, LocalizationHelpers.languages));
  }
}
