import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

part './app_colors.dart';

part './app_fonts.dart';

class AppTheme {
  static ColorScheme get _appColorScheme => ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
  );

  static AppBarTheme get appBarTheme => const AppBarTheme(
    backgroundColor: AppColors.primary,
    elevation: 0,
    centerTitle: false,
    foregroundColor: AppColors.white,
  );

  static DrawerThemeData get drawerThemeDate =>
      const DrawerThemeData(backgroundColor: AppColors.grey50);

  static ThemeData get light => ThemeData.light(useMaterial3: false).copyWith(
    colorScheme: _appColorScheme.copyWith(
      primary: AppColors.primary,
      secondary: AppColors.primarySecondary,
    ),
    appBarTheme: appBarTheme,
    iconTheme: const IconThemeData(color: AppColors.white),
    scaffoldBackgroundColor: AppColors.white,
    drawerTheme: drawerThemeDate,
    brightness: Brightness.light,
    textTheme: AppFonts.defaultTextTheme(ThemeData.light()),
  );
}
