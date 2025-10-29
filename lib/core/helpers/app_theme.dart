import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

// Light Theme
ThemeData lightTheme() => ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.mainColor,
  scaffoldBackgroundColor: Colors.white,
  cardColor: Colors.white,

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.mainColor,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 25,
      fontWeight: FontWeight.w700,
    ),
  ),

  colorScheme: ColorScheme.light(
    primary: AppColors.mainColor,
    secondary: AppColors.lightGreen,
    surface: Colors.white,
    error: AppColors.red,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.black,
  ),

  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black),
    titleLarge: TextStyle(color: Colors.black),
  ),

  iconTheme: const IconThemeData(color: Colors.black87),
);

// Dark Theme
ThemeData darkTheme() => ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.darkMainColor,
  scaffoldBackgroundColor: const Color(0xFF121212),
  cardColor: const Color(0xFF1E1E1E),

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.darkMainColor,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 25,
      fontWeight: FontWeight.w700,
    ),
  ),

  colorScheme: ColorScheme.dark(
    primary: AppColors.darkMainColor,
    secondary: AppColors.lightGreen,
    surface: const Color(0xFF1E1E1E),
    error: AppColors.red,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.white,
  ),

  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    titleLarge: TextStyle(color: Colors.white),
  ),

  iconTheme: const IconThemeData(color: Colors.white70),
);