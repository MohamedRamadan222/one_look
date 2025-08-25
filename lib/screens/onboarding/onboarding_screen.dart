import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/screens/onboarding/onboarding_screen2.dart';

import '../../global_widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              SvgPicture.asset("assets/lay2.svg", width: 90),
              SvgPicture.asset("assets/lay1.svg", width: 60),
              Gap(20),
              Text(
                "Welcome to",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                "OneLook",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Gap(20),
              Text("Just take a look and take action!"),
              Spacer(),
              CustomButton(
                title: "Let’s start",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => OnboardingScreen2()),
                  );
                },
              ),
              Gap(40),
            ],
          ),
        ),
      ),
    );
  }
}
