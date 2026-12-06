import 'package:flutter/material.dart';

class OnboardingProvider extends ChangeNotifier {
  final PageController pageController = PageController();
  bool isLastPage = false;
  int currentPage = 0;
  void updatePage(int index) {
    currentPage = index;
    if (currentPage == 2) {
      isLastPage = true;
    } else {
      isLastPage = false;
    }
    notifyListeners();
  }
}
