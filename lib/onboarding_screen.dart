import 'package:flow_talk/colors.dart';
import 'package:flow_talk/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'onboarding_card.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          // PageView for Onboarding Screens
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            children: const [
               OnboardingPage(
                image: 'assets/lottie/Animation - 1732843404139.json', // Replace with your image
                title: 'Welcome to App',
                description: 'This is the first onboarding screen.',
              ),
              OnboardingPage(
                image: 'assets/lottie/Animation - 1732843491759.json', // Replace with your image
                title: 'Get Started',
                description: 'This is the second onboarding screen.',
              ),
            ],
          ),

          // Skip Button
          Positioned(
            left: screenWidth * 0.81,
            top: screenHeight * 0.05,
            child: TextButton(
              onPressed: () {
                // Navigate to another screen or close onboarding
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },
              child: Text(
                'Skip',
                style: TextStyle(
                    color: AppColors.prColor3,
                    fontSize: 16
                ),
              ),
            ),
          ),

          // three dot animation
          Positioned(
            bottom: screenHeight * 0.1,
            left: screenWidth * 0.45,
            child: SmoothPageIndicator(
              controller: _pageController, // PageController
              count: 2, // Number of pages
              effect: const ExpandingDotsEffect(
                activeDotColor: Colors.blue, // Active dot color
                dotColor: Colors.grey, // Inactive dot color
                dotHeight: 10,
                dotWidth: 10,
                spacing: 8.0, // Space between dots
                expansionFactor: 3, // How big the active dot expands
              ),
            ),
          ),

          //Back Button
          if (_currentIndex > 0)
            Positioned(
              bottom: screenHeight * 0.03,
              left: screenWidth * 0.04,
              child: ElevatedButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  backgroundColor: AppColors.bdText

                ),
                child: Text(
                    _currentIndex > 0 ? 'Back' : '    ',
                  style: const TextStyle(
                    color: AppColors.prColor
                  ),
                ),
              ),
            ),

          //  Next Button
          Positioned(
            bottom: screenHeight * 0.03,
            left: screenWidth * 0.75,
            child: ElevatedButton(
              onPressed: () {
                if (_currentIndex < 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  // Navigate to another screen when done
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                backgroundColor: AppColors.bdText,
              ),
              child: Text(
                'Next',
                style: TextStyle(
                    color: AppColors.prColor, fontSize: screenWidth * 0.04),
              ),
            ),
          ),
        ],
      ),
    );
  }
}