import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.title, required this.onPressed});

  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.purplePlum,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Stack(
          children: [
            Center(
              child: Text(
                title,
                style: TextStyle(fontSize: 18, color: AppColors.white),
              ),
            ),
            Positioned(
              right: 4,
              top: 0,
              bottom: 0,
              child: Icon(Icons.arrow_forward, color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
