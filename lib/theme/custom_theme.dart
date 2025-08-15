import 'package:flutter/material.dart';

import 'package:movie_app/theme/palette.dart';

class CustomTheme {
  static ThemeData darkTheme(BuildContext context) {
    final theme = Theme.of(context);
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSwatch(
        brightness: Brightness.dark,
        primarySwatch: MaterialColor(Palette.red500.toARGB32(), const {
          100: Palette.red100,
          200: Palette.red200,
          300: Palette.red300,
          400: Palette.red400,
          500: Palette.red500,
          600: Palette.red600,
          700: Palette.red700,
          800: Palette.red800,
          900: Palette.red900,
        }),
        accentColor: Palette.red500,
      ),
      scaffoldBackgroundColor: Palette.almostBlack,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Palette.almostBlack,
      ),
      textTheme: theme.primaryTextTheme.copyWith(),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(backgroundColor: Palette.red500),
      ),
    );
  }
}
