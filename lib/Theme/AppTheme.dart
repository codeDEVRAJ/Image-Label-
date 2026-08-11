import 'package:flutter/material.dart';
import 'package:imagelable/Theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
class AppTheme{
  static final lightThemeMode = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppPallete.background,

    colorScheme: ColorScheme.light(
      primary: AppPallete.primary,
      onPrimary: Colors.white,

      secondary: AppPallete.secondary,
      onSecondary: Colors.white,

      surface: AppPallete.surface,
      onSurface: AppPallete.textPrimary,

      error: AppPallete.error,
      onError: Colors.white,

      outline: AppPallete.border,
      onSurfaceVariant: AppPallete.textSecondary,
    ),
    appBarTheme: AppBarTheme(backgroundColor: AppPallete.background , foregroundColor: AppPallete.textPrimary  , elevation: 0 ) ,
    textTheme: GoogleFonts.interTextTheme(),


  );
}