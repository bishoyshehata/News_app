import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,

  scaffoldBackgroundColor: const Color(0xffF5F5F5),

  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xffFFFFFF),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
      ),
      foregroundColor: Color(0xffC53030),
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xffC53030),
      shape: RoundedRectangleBorder(),

      foregroundColor: Color(0xffFFFCFC),
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    ),
  ),
  // splashFactory: NoSplash.splashFactory,
);
