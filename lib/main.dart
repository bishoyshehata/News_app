import 'package:flutter/material.dart';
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
      theme: ThemeData(
        primaryColor: Color(0xffC53030),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: OnboardingScreen(),
    );
  }
}
