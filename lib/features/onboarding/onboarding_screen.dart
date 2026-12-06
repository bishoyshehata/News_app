import 'package:flutter/material.dart';
import 'package:news_app/features/onboarding/controllers/onboarding_controller.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'models/onboarding_model.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      builder: (context, child) {
        var controller = context.read<OnboardingProvider>();
        return Scaffold(
          backgroundColor: Color(0xffF5F5F5),
          appBar: AppBar(
            backgroundColor: const Color(0xffF5F5F5),
            actions: [
              Consumer<OnboardingProvider>(
                builder: (context, value, child) {
                  return !value.isLastPage
                      ? TextButton(
                          onPressed: () {},
                          child: Text("Skip"),
                        )
                      : SizedBox.shrink();
                },
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  onPageChanged: (index) {
                    controller.updatePage(index);
                  },
                  controller: controller.pageController,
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
                        ],
                      ),
                    );
                  },
                ),
              ),

              Consumer<OnboardingProvider>(
                builder:
                    (
                      BuildContext context,
                      OnboardingProvider value,
                      Widget? child,
                    ) {
                      return SmoothPageIndicator(
                        controller: value.pageController, // PageController
                        count: 3,
                        effect: ExpandingDotsEffect(
                          dotColor: Color(0xffD3D3D3),
                          activeDotColor: Color(0xffC53030),
                        ), // your preferred effect
                        onDotClicked: (index) {
                          value.pageController
                              .animateToPage(
                                index,
                                duration: Duration(
                                  milliseconds: 500,
                                ),
                                curve: Curves.easeOut,
                              );
                        },
                      );
                    },
              ),
              SizedBox(height: 161),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 30,
                  left: 16,
                  right: 16,
                ),

                child: Consumer<OnboardingProvider>(
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(
                          MediaQuery.sizeOf(context).width,
                          52,
                        ),
                      ),
                      onPressed: () {
                        value.pageController.nextPage(
                          duration: Duration(
                            milliseconds: 500,
                          ),
                          curve: Curves.easeOut,
                        );
                      },
                      child: Text(
                        value.isLastPage
                            ? "Get started"
                            : "Next",
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
