import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,

  scaffoldBackgroundColor: const Color(0xffF5F5F5),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
      ),
      foregroundColor: Color(0xffC53030),
    ),
  ),
  // splashFactory: NoSplash.splashFactory,
);
