import 'package:clear_zone/app/shared_blocs/localization_cubit/localization_cubit.dart';
import 'package:clear_zone/app/theme/app_theme.dart';
import 'package:clear_zone/core/device_utils.dart';
import 'package:clear_zone/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/router.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final router = AppRouter().router();

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider<LocalizationCubit>(
            create: (context) => LocalizationCubit(),
          ),
        ],
        child: BlocBuilder<LocalizationCubit, LocalizationState>(
          builder: (context, state) {
            Locale? locale;
            if (state is LocalizationChanged) {
              locale = state.locale;
            }
            final isAndroid = Theme.of(context).platform == TargetPlatform.android;
            if (isAndroid) {
              final isMobile = DeviceUtils.isMobile(context);
              final isTablet = DeviceUtils.isTablet(context);
              if (isMobile) {
                SystemChrome.setPreferredOrientations(<DeviceOrientation>[DeviceOrientation.portraitUp]);
              } else if (isTablet) {
                SystemChrome.setPreferredOrientations(<DeviceOrientation>[
                  DeviceOrientation.landscapeLeft,
                  DeviceOrientation.landscapeRight,
                ]);
              }
            }
            return MaterialApp.router(
              routerConfig: router,
              locale: locale,
              debugShowCheckedModeBanner: false,
              theme: ThemeData.from(colorScheme: darkColorScheme),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            );
          },
        ),
      );
}
