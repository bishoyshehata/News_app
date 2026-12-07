import 'package:flutter/material.dart';
import 'package:news_app/core/theme/light_theme.dart';
import 'package:news_app/features/home/home.dart';

import 'features/onboarding/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      theme: lightTheme,
      home: HomeScreen(),
    );
  }
}
