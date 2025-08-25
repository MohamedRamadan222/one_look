import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:todo_app/core/app_colors.dart';
import 'package:todo_app/screens/authentication/login_screen.dart';

import 'onboarding_model.dart';

class OnboardingScreen2 extends StatefulWidget {
  OnboardingScreen2({super.key});

  final List<OnboardingModel> onboardingPages = [
    OnboardingModel(
      title: "Keep calm and stay in control",
      subTitle: "You can check your health with just one look.",
      image: "assets/layer1.png",
    ),
    OnboardingModel(
      title: "Keep calm and stay in control",
      subTitle: "You can check your health with just one look.",
      image: "assets/layer2.png",
    ),
    OnboardingModel(
      title: "Don’t miss a single pill, ever!",
      subTitle: "Plan your supplementation in details.",
      image: "assets/layer1.png",
    ),
    OnboardingModel(
      title: "Exercise more & breathe better",
      subTitle: "Learn, measure, set daily goals.",
      image: "assets/layer2.png",
    ),
  ];

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.violetLight,
        body: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: widget.onboardingPages.length,
              itemBuilder: (context, index) {
                final item = widget.onboardingPages[index];
                return _buildPage(item);
              },
            ),
            Positioned(
              right: 15,
              top: 15,
              child: SizedBox(
                width: 100,
                height: 32,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.violetLight,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: AppColors.purplePlum, width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (c) => LoginScreen()),
                    );
                  },
                  child: Text(
                    "Skip intro",
                    maxLines: 1,
                    style: TextStyle(fontSize: 12, color: AppColors.purplePlum),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 155,
              right: 155,
              bottom: 70,
              child: SizedBox(
                width: 40,
                height: 85,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.purplePlum,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    if (_currentPage == widget.onboardingPages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (c) => LoginScreen()),
                      );
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },

                  child: Center(
                    child: Icon(
                      Icons.arrow_right_alt_outlined,
                      color: AppColors.white,
                      size: 35,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 40,
              child: Center(
                child: SmoothPageIndicator(
                  controller: _controller, // نفس الـ PageController
                  count: widget.onboardingPages.length,
                  effect: WormEffect(
                    dotHeight: 4,
                    dotWidth: 40,
                    spacing: 8,
                    activeDotColor: AppColors.purplePlum.withValues(alpha: 0.9),
                    dotColor: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingModel item) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(item.image, height: 250),
          const SizedBox(height: 30),
          Text(
            item.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            item.subTitle,
            style: const TextStyle(fontSize: 16, color: Colors.black),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
