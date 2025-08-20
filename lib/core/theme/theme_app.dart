import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/theme/app_colors.dart';



// Light Theme
final ThemeData lightTheme = ThemeData.light().copyWith(
  colorScheme: const ColorScheme.light().copyWith(
    primary: AppColors.greenLightPrimary,
    secondary: AppColors.tealGreen,
    surface: Colors.white,
    onSurface: Colors.black,
  ),
  scaffoldBackgroundColor: AppColors.greyBackground,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.greenLightPrimary,
    foregroundColor: Colors.white,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
  ),
  iconTheme: const IconThemeData(color: AppColors.iconGrey),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.black87),
    bodySmall: TextStyle(color: AppColors.textGrey),
    titleMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.tealGreen,
    foregroundColor: Colors.white,
  ),
);

// Dark Theme
final ThemeData darkTheme = ThemeData.dark().copyWith(
  colorScheme: const ColorScheme.dark().copyWith(
    primary: AppColors.darkAppBar,
    secondary: AppColors.tealGreen,
    surface: AppColors.darkCard,
    onSurface: AppColors.darkTextPrimary,
  ),
  scaffoldBackgroundColor: AppColors.darkBackground,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.darkAppBar,
    elevation: 0,
    foregroundColor: AppColors.darkTextPrimary,
    iconTheme: IconThemeData(color: AppColors.darkTextPrimary),
  ),
  iconTheme: const IconThemeData(color: AppColors.darkTextSecondary),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.darkTextPrimary),
    bodySmall: TextStyle(color: AppColors.darkTextSecondary),
    titleMedium: TextStyle(color: AppColors.darkTextPrimary, fontWeight: FontWeight.w600),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.tealGreen,
    foregroundColor: Colors.white,
  ),
);
