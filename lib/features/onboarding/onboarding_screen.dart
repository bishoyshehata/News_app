import 'package:flutter/material.dart';
import 'package:news_app/features/onboarding/models/onboarding_model.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      body: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                OnboardingModel.onboardingData[index].image,
                height: 347,
                width: 297,
              ),
              SizedBox(height: 24),
              Text(
                OnboardingModel.onboardingData[index].title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: Color(0xff4E4B66),
                ),
              ),
              SizedBox(height: 12),

              Text(
                textAlign: TextAlign.center,
                OnboardingModel.onboardingData[index].description,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xff6E7191),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
