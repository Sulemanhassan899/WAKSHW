import 'dart:async';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/reset_password.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/custom_animated_row.dart';
import 'package:WAkSHW/views/widget/double_white_contianers.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedListView(
        children: [
          Gap(20),
          Bounce(
            onTap: () {
              Get.back();
            },
            child: Row(
              children: [
                CommonImageView(imagePath: Assets.imagesBackWhite, height: 32),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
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
                    lineHeight: 1.5,
                    textAlign: TextAlign.center,
                    letterSpacing: 5,
                    color: kWhite,
                    weight: FontWeight.w900,
                  ),
                ],
              ),
            ],
          ),
          const Gap(30),
          DoubleWhiteContainers2(
            child: AnimatedColumn(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const MyText(
                  text: "OTP Verification",
                  size: 24,
                  weight: FontWeight.w700,
                  color: kBlack,
                ),
                const SizedBox(height: 8),
                MyText(
                  text:
                      "Enter OTP sent to ${widget.email}\nto verify your account",
                  size: 14,
                  color: kSubText,
                  textAlign: TextAlign.center,
                  weight: FontWeight.w400,
                ),
                const SizedBox(height: 24),

                // OTP Input Field
                Pinput(
                  length: 6,

                  defaultPinTheme: PinTheme(
                    width: 48,
                    height: 56,
                    textStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: kBlack,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: kSubText.withOpacity(0.3),
                        width: 2,
                      ),
                      color: kWhite,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                  focusedPinTheme: PinTheme(
                    width: 48,
                    height: 56,
                    textStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: kBlack,
                    ),
                    decoration: BoxDecoration(
                      color: kWhite,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: kPrimaryColor, width: 2),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                  submittedPinTheme: PinTheme(
                    width: 48,
                    height: 56,
                    textStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: kBlack,
                    ),
                    decoration: BoxDecoration(
                      color: kWhite,
                      border: Border.all(color: kPrimaryColor, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                  errorPinTheme: PinTheme(
                    width: 48,
                    height: 56,
                    textStyle: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: kredColor,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: kredColor, width: 2),
                      color: kWhite,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                ),

                const SizedBox(height: 24),

                // Timer and Resend
                GestureDetector(
                  child: AnimatedRow(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const MyText(
                        text: "Didn't receive OTP? ",
                        size: 14,
                        color: kSubText,
                        weight: FontWeight.w400,
                      ),
                      MyText(text: "Resend", size: 14, weight: FontWeight.w600),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Confirm Button with Loading State
                MyButton(
                  onTap: () {
                    Get.offAll(() => ResetPasswordScreen());
                  },
                  hasgrad: true,
                  buttonText: "Confirm",
                ),

                const Gap(24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
