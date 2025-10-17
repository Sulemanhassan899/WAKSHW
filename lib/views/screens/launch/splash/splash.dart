import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/screens/auth/login.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import '../../../../generated/assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Using GetX delayed navigation
    Future.delayed(const Duration(seconds: 5), () {
      Get.off(() => const LoginScreen()); // Replace current screen
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Animate(
              effects: const [
                MoveEffect(
                  duration: Duration(milliseconds: 1500),
                  begin: Offset(0, 80),
                ),
              ],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesLogo,
                    height: 100,
                    radius: 20,
                  ),
                  Gap(20),
                  MyText(
                    text: "WAKSHW\nWholesale Footwear",
                    size: 20,
                    lineHeight: 0,
                    textAlign: TextAlign.center,
                    letterSpacing: 5,
                    color: kWhite,
                    weight: FontWeight.w900,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
