import 'package:flutter/material.dart';
import 'package:news_app/features/onboarding/controllers/onboarding_controller.dart';
import 'package:provider/provider.dart';

import 'models/onboarding_model.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: Scaffold(
        backgroundColor: Color(0xffF5F5F5),
        appBar: AppBar(
          backgroundColor: const Color(0xffF5F5F5),
          actions: [
            Consumer<OnboardingProvider>(
              builder: (context, value, child) {
                return value.currentPage != 2
                    ? TextButton(
                        onPressed: () {},
                        child: Text("Skip"),
                      )
                    : SizedBox.shrink();
              },
            ),
          ],
        ),
        body: Consumer<OnboardingProvider>(
          builder: (context, value, child) {
            return PageView.builder(
              onPageChanged: (index) {
                value.updatePage(index);
              },
              controller: pageController,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        OnboardingModel
                            .onboardingData[index]
                            .image,
                        height: 347,
                        width: 297,
                      ),
                      SizedBox(height: 24),
                      Text(
                        OnboardingModel
                            .onboardingData[index]
                            .title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: Color(0xff4E4B66),
                        ),
                      ),
                      SizedBox(height: 12),

                      Text(
                        textAlign: TextAlign.center,
                        OnboardingModel
                            .onboardingData[index]
                            .description,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xff6E7191),
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: 20,
                        ),

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(
                              MediaQuery.sizeOf(context)
                                  .width,
                              52,
                            ),
                          ),
                          onPressed: () {
                            pageController.nextPage(
                              duration: Duration(
                                milliseconds: 500,
                              ),
                              curve: Curves.easeOut,
                            );
                          },
                          child: value.currentPage != 2
                              ? Text("Next")
                              : Text("Get started"),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
