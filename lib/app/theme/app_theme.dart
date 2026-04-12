import 'package:flutter/material.dart';

abstract final class AppColors {
  static const inkDark = Color(0xff121a33);
  static const inkDarker = Color.fromARGB(255, 14, 22, 46);
  static const ink = Color(0xff222b47);
  static const inkBright = Color(0xff3e4969);
  static const inkBrighter = Color(0xff9497b6);
  static const inkBrightest = Color(0xffc3c5d8);

  static const pale = Color(0xffe8eaf8);
  static const paleGray = Color(0xffebecf5);

  static const pinkyRed = Color(0x91ff1f3a);
  static const snow = Color(0xfffafafe);
  static const cherry = Color(0xffff1f58);

  static const corpDarker = Color(0xff006a77);
  static const corpDark = Color(0xff0096a9);
  static const corp = Color(0xff00cae5);
  static const corpBright = Color(0xff47f6ff);
  static const corpBrighter = Color(0xffa8fbff);
  static const corpBrightest = Color(0xffe3feff);

  static const appleDarker = Color(0xff009841);
  static const appleDark = Color(0xff00ce58);
  static const apple = Color(0xff00e963);
  static const appleBright = Color(0xff40ff92);
  static const appleBrighter = Color(0xff98ffc4);
  static const appleBrightest = Color(0xffdaffea);

  static const limeDark = Color(0xffbed300);
  static const lime = Color(0xffe4fd03);
  static const limeBright = Color(0xfff3ff89);

  static const lightBlueGrey = Color(0xffcccdda);
  static const blueyGrey = Color(0xff9497b6);

  static const originalYellow = Colors.yellow;
  static const black = Colors.black;
  static const customBlue = Color.fromARGB(255, 36, 35, 140);
}

/// Light Theme
const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.ink,
  onPrimary: AppColors.snow,
  primaryContainer: AppColors.pale,
  onPrimaryContainer: AppColors.inkDark,
  secondary: AppColors.corpDark,
  onSecondary: AppColors.snow,
  secondaryContainer: AppColors.corpBrightest,
  onSecondaryContainer: AppColors.corpDarker,
  tertiary: AppColors.appleDark,
  onTertiary: AppColors.snow,
  tertiaryContainer: AppColors.appleBrightest,
  onTertiaryContainer: AppColors.appleDarker,
  error: AppColors.cherry,
  errorContainer: Color(0xFFFFD9E1),
  onError: AppColors.snow,
  onErrorContainer: Color(0xFF3D0015),
  background: AppColors.snow,
  onBackground: AppColors.inkDark,
  surface: AppColors.snow,
  onSurface: AppColors.inkDark,
  surfaceContainer: AppColors.paleGray,
  surfaceContainerHighest: AppColors.pale,
  onSurfaceVariant: AppColors.inkBright,
  outline: AppColors.blueyGrey,
  outlineVariant: AppColors.lightBlueGrey,
  shadow: AppColors.black,
  scrim: AppColors.black,
  inverseSurface: AppColors.inkDark,
  onInverseSurface: AppColors.pale,
  inversePrimary: AppColors.inkBrightest,
  surfaceTint: AppColors.ink,
  onTertiaryFixed: AppColors.appleDarker,
  onTertiaryFixedVariant: AppColors.appleDark,
  onPrimaryFixed: AppColors.cherry,
);

/// Dark Theme
const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: AppColors.ink,
  onPrimary: AppColors.inkDark,
  primaryContainer: AppColors.ink,
  onPrimaryContainer: AppColors.pale,
  secondary: AppColors.corp,
  onSecondary: AppColors.inkDark,
  secondaryContainer: AppColors.corpDarker,
  onSecondaryContainer: AppColors.corpBrightest,
  tertiary: AppColors.appleBright,
  onTertiary: AppColors.inkDark,
  tertiaryContainer: AppColors.appleDarker,
  onTertiaryContainer: AppColors.appleBrightest,
  error: Color(0xFFFF8AA8),
  errorContainer: Color(0xFF5C1027),
  onError: Color(0xFF2B0010),
  onErrorContainer: Color(0xFFFFD9E1),
  background: AppColors.inkDarker,
  onBackground: AppColors.pale,
  surface: AppColors.inkDark,
  onSurface: AppColors.pale,
  surfaceContainer: AppColors.ink,
  surfaceContainerHighest: AppColors.inkBright,
  onSurfaceVariant: AppColors.inkBrightest,
  outline: AppColors.inkBrighter,
  outlineVariant: AppColors.inkBright,
  shadow: AppColors.black,
  scrim: AppColors.black,
  inverseSurface: AppColors.pale,
  onInverseSurface: AppColors.inkDark,
  inversePrimary: AppColors.ink,
  surfaceTint: AppColors.inkBrightest,
  tertiaryFixed: AppColors.apple,
);

const accent = AppColors.cherry;
const infoColor = AppColors.corp;

const lightCustomColors = CustomColors(
  sourceAccent: AppColors.cherry,
  accent: AppColors.cherry,
  onAccent: AppColors.snow,
  accentContainer: Color(0xFFFFD9E1),
  onAccentContainer: Color(0xFF3D0015),
  infoColor: AppColors.corp,
);

const darkCustomColors = CustomColors(
  sourceAccent: AppColors.cherry,
  accent: Color(0xFFFF8AA8),
  onAccent: Color(0xFF3D0015),
  accentContainer: Color(0xFF5C1027),
  onAccentContainer: Color(0xFFFFD9E1),
  infoColor: AppColors.corpBright,
);

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.sourceAccent,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.infoColor,
  });

  final Color? sourceAccent;
  final Color? accent;
  final Color? onAccent;
  final Color? accentContainer;
  final Color? onAccentContainer;
  final Color? infoColor;

  @override
  CustomColors copyWith({
    Color? sourceAccent,
    Color? accent,
    Color? onAccent,
    Color? accentContainer,
    Color? onAccentContainer,
    Color? infoColor,
  }) {
    return CustomColors(
      sourceAccent: sourceAccent ?? this.sourceAccent,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentContainer: accentContainer ?? this.accentContainer,
      onAccentContainer: onAccentContainer ?? this.onAccentContainer,
      infoColor: infoColor ?? this.infoColor,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;

    return CustomColors(
      sourceAccent: Color.lerp(sourceAccent, other.sourceAccent, t),
      accent: Color.lerp(accent, other.accent, t),
      onAccent: Color.lerp(onAccent, other.onAccent, t),
      accentContainer: Color.lerp(accentContainer, other.accentContainer, t),
      onAccentContainer: Color.lerp(onAccentContainer, other.onAccentContainer, t),
      infoColor: Color.lerp(infoColor, other.infoColor, t),
    );
  }

  CustomColors harmonized(ColorScheme dynamic) {
    return copyWith();
  }
}
