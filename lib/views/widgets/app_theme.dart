import 'package:flutter/material.dart';

import '../../ui/tokens/app_colors.dart';

ThemeData getTheme({bool isDarkMode = false}) {
  final AppColors colors =
      isDarkMode ? const AppDarkColors() : const AppLightColors();
  final AppTheme appTheme = isDarkMode ? AppDarkTheme() : AppLightTheme();

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: colors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colors.accent,
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
      surface: colors.surface1,
    ),
    extensions: <ThemeExtension<dynamic>>[appTheme],
    appBarTheme: AppBarTheme(
      backgroundColor: colors.bg,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: colors.text),
      titleTextStyle: TextStyle(
        color: colors.text,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: colors.surface1,
      selectedItemColor: colors.accent,
      unselectedItemColor: colors.text3,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),
    splashFactory: NoSplash.splashFactory,
  );
}

class AppLightTheme extends AppTheme {}

class AppDarkTheme extends AppTheme {}

abstract class AppTheme extends ThemeExtension<AppTheme> {
  @override
  ThemeExtension<AppTheme> copyWith() => this;

  @override
  ThemeExtension<AppTheme> lerp(ThemeExtension<AppTheme>? other, double t) =>
      this;

  Color get primaryColor => const Color(0xFF702D38); // Burgundy
  Color get backgroundColor => const Color(0xFFF7F1E5); // Warm Cream
  Color get successColor => const Color(0xFF55745B); // Muted Green
  Color get errorColor => const Color(0xFFB83A38); // Red

  AppButtonTheme get primaryButtonTheme => AppButtonTheme(
        defaultColor: const Color(0xFF702D38),
        defaultTextColor: Colors.white,
        activeColor: const Color(0xFF5A202A),
        activeTextColor: Colors.white,
        hoverColor: const Color(0xFF8A3A46),
        hoverTextColor: Colors.white,
      );

  AppButtonTheme get secondaryButtonTheme => AppButtonTheme(
        defaultColor: const Color(0xFFD4AE68),
        defaultTextColor: const Color(0xFF352B29),
        activeColor: const Color(0xFFB88E44),
        activeTextColor: Colors.white,
        hoverColor: const Color(0xFFE5C487),
        hoverTextColor: const Color(0xFF352B29),
      );
}

class AppButtonTheme {
  AppButtonTheme({
    required this.defaultColor,
    this.activeColor,
    this.hoverColor,
    required this.defaultTextColor,
    this.activeTextColor,
    this.hoverTextColor,
  });

  final Color defaultColor;
  final Color? activeColor;
  final Color? hoverColor;
  final Color defaultTextColor;
  final Color? activeTextColor;
  final Color? hoverTextColor;
}
